var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
@group(0) @binding(2) var<uniform> pp: array<vec4<u32>, 6>;
@group(0) @binding(0) var<storage, read_write> PX: array<u32>;
@group(0) @binding(1) var<storage, read_write> PO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn PlPool(@builtin(workgroup_id) a_PlPool_gid: vec3<u32>, @builtin(local_invocation_id) a_PlPool_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: f32;
  var p5: bool;
  var p6: bool;
  var p7: f32;
  var p8: u32;
  var p9: u32;
  var p10: u32;
  var p11: u32;
  var p12: f32;
  var p13: bool;
  var p14: bool;
  var p15: f32;
  var p16: bool;
  var p17: bool;
  var p18: f32;
  var p19: u32;
  var p20: u32;
  var p21: u32;
  var p22: bool;
  var p23: bool;
  var p24: u32;
  var p25: bool;
  var p26: bool;
  var p27: bool;
  var p28: bool;
  var p29: u32;
  var p30: u32;
  var p31: f32;
  var p32: f32;
  var p33: bool;
  var p34: bool;
  var p35: f32;
  var p36: f32;
  var p37: bool;
  var p38: bool;
  var p39: f32;
  var p40: bool;
  var p41: bool;
  var p42: f32;
  var p43: f32;
  var p44: bool;
  var p45: bool;
  var p46: f32;
  var p47: u32;
  var p48: f32;
  var p49: bool;
  var p50: bool;
  var p51: u32;
  var p52: bool;
  var p53: bool;
  var p54: u32;
  var p55: u32;
  var p56: u32;
  var p57: f32;
  var p58: bool;
  var p59: bool;
  var p60: f32;
  var p61: u32;
  var p62: u32;
  var p63: u32;
  var p64: u32;
  var p65: f32;
  var p66: bool;
  var p67: bool;
  var p68: f32;
  var p69: bool;
  var p70: bool;
  var p71: f32;
  var p72: u32;
  var p73: u32;
  var p74: u32;
  var p75: bool;
  var p76: bool;
  var p77: u32;
  var p78: bool;
  var p79: bool;
  var p80: bool;
  var p81: bool;
  var p82: u32;
  var p83: u32;
  var p84: f32;
  var p85: f32;
  var p86: bool;
  var p87: bool;
  var p88: f32;
  var p89: f32;
  var p90: bool;
  var p91: bool;
  var p92: f32;
  var p93: bool;
  var p94: bool;
  var p95: f32;
  var p96: f32;
  var p97: bool;
  var p98: bool;
  var p99: f32;
  var p100: u32;
  var p101: f32;
  var v180: bool;
  var v248: u32;
  var v339: bool;
  var v407: u32;
  var v465: u32;
  let v101 = a_PlPool_gid;
  let v102 = a_PlPool_tid;
  loop {
    let v103 = pp[0][3];
    let v104 = v101[1];
    let v105 = v104 * v103;
    let v106 = v101[0];
    let v107 = v105 + v106;
    let v108 = v107 * 256u;
    let v109 = v102[0];
    let v110 = v108 + v109;
    let v111 = pp[0][1];
    let v112 = (v111 == 0u);
    if v112 {
      let v113 = pp[0][0];
      let v114 = (v110 >= v113);
      if v114 {
        break;
      }
      let v115 = pp[5][0];
      let v116 = v115 + v110;
      let v117 = v116 * 4u;
      let v118 = v117 >> 2u;
      loop {
        let v119 = pp[4][2];
        let v120 = v110 % v119;
        let v121 = v110 / v119;
        let v122 = pp[4][1];
        let v123 = v121 % v122;
        let v124 = v121 / v122;
        let v125 = pp[4][3];
        let v126 = pp[1][1];
        let v127 = v124 * v126;
        let v128 = pp[1][2];
        let v129 = v127 * v128;
        let v130 = v125 + v129;
        let v131 = pp[2][1];
        let v132 = v123 * v131;
        let v133 = i32(v132);
        let v134 = pp[3][1];
        let v135 = i32(v134);
        let v136 = v133 - v135;
        let v137 = pp[2][2];
        let v138 = v120 * v137;
        let v139 = i32(v138);
        let v140 = pp[3][2];
        let v141 = i32(v140);
        let v142 = v139 - v141;
        p57 = -3.4028234663852885981170418348451692544e38f;
        p58 = false;
        p59 = true;
        p60 = 0.0f;
        p61 = 0u;
        p62 = 0u;
        p63 = 0u;
        loop {
          let v143 = pp[1][3];
          let v144 = (p63 < v143);
          if !(v144) {
            break;
          }
          let v145 = pp[2][3];
          let v146 = p63 * v145;
          let v147 = i32(v146);
          let v148 = v136 + v147;
          let v149 = -v135;
          let v150 = (v148 >= v149);
          if v150 {
            let v151 = pp[3][3];
            let v152 = v126 + v151;
            let v153 = i32(v152);
            let v154 = (v148 < v153);
            p66 = v154;
          } else {
            p66 = v150;
          }
          let v155 = (v148 >= 0i);
          if v155 {
            let v156 = i32(v126);
            let v157 = (v148 < v156);
            p67 = v157;
          } else {
            p67 = v155;
          }
          p68 = p57;
          p69 = p58;
          p70 = p59;
          p71 = p60;
          p72 = p61;
          p73 = p62;
          p74 = 0u;
          loop {
            let v158 = pp[2][0];
            let v159 = (p74 < v158);
            if !(v159) {
              break;
            }
            let v160 = pp[3][0];
            let v161 = p74 * v160;
            let v162 = i32(v161);
            let v163 = v142 + v162;
            if p66 {
              let v164 = -v141;
              let v165 = (v163 >= v164);
              p75 = v165;
            } else {
              p75 = p66;
            }
            if p75 {
              let v166 = pp[4][0];
              let v167 = v128 + v166;
              let v168 = i32(v167);
              let v169 = (v163 < v168);
              p76 = v169;
            } else {
              p76 = p75;
            }
            if p76 {
              let v170 = p73 + 1u;
              p77 = v170;
            } else {
              p77 = p73;
            }
            let v171 = !p67;
            if v171 {
              p78 = v171;
            } else {
              let v172 = (v163 < 0i);
              p78 = v172;
            }
            if p78 {
              p79 = p78;
            } else {
              let v173 = i32(v128);
              let v174 = (v163 >= v173);
              p79 = v174;
            }
            if p79 {
              p96 = p68;
              p97 = p69;
              p98 = p70;
              p99 = p71;
              p100 = p72;
              continue;
            }
            let v175 = u32(v148);
            let v176 = v175 * v128;
            let v177 = v130 + v176;
            let v178 = u32(v163);
            let v179 = v177 + v178;
            loop {
              v180 = (v111 == 1u);
              if v180 {
                p80 = v180;
              } else {
                let v181 = (v111 == 2u);
                p80 = v181;
              }
              if p80 {
                p82 = 2u;
                break;
              }
              let v182 = (v111 == 6u);
              if v182 {
                p81 = v182;
              } else {
                let v183 = (v111 == 7u);
                p81 = v183;
              }
              if p81 {
                p82 = 1u;
                break;
              }
              let v184 = (v111 == 5u);
              if v184 {
                p82 = 8u;
                break;
              }
              p82 = 4u;
              break;
            }
            loop {
              let v185 = (p82 == 4u);
              if v185 {
                let v186 = v179 * 4u;
                let v187 = v186 >> 2u;
                let v188 = PX[(v187 * 4u) >> 2u];
                p83 = v188;
                break;
              }
              let v189 = (p82 == 2u);
              if v189 {
                let v190 = v179 >> 1u;
                let v191 = v190 * 4u;
                let v192 = v191 >> 2u;
                let v193 = PX[(v192 * 4u) >> 2u];
                let v194 = v179 & 1u;
                let v195 = v194 * 16u;
                let v196 = v195 & 31u;
                let v197 = v193 >> v196;
                let v198 = v197 & 65535u;
                p83 = v198;
                break;
              }
              let v199 = v179 >> 2u;
              let v200 = v199 * 4u;
              let v201 = v200 >> 2u;
              let v202 = PX[(v201 * 4u) >> 2u];
              let v203 = v179 & 3u;
              let v204 = v203 * 8u;
              let v205 = v204 & 31u;
              let v206 = v202 >> v205;
              let v207 = v206 & 255u;
              p83 = v207;
              break;
            }
            loop {
              if v180 {
                loop {
                  let v208 = p83 & 32768u;
                  let v209 = v208 << 16u;
                  let v210 = p83 >> 10u;
                  let v211 = v210 & 31u;
                  let v212 = p83 & 1023u;
                  let v213 = (v211 == 31u);
                  if v213 {
                    let v214 = v209 | 2139095040u;
                    let v215 = v212 << 13u;
                    let v216 = v214 | v215;
                    let v217 = bitcast<f32>(v216);
                    p84 = v217;
                    break;
                  }
                  let v218 = (v211 == 0u);
                  if v218 {
                    let v219 = (v212 == 0u);
                    if v219 {
                      let v220 = bitcast<f32>(v209);
                      p84 = v220;
                      break;
                    }
                    let v221 = f32(v212);
                    let v222 = v221 * 5.9604645E-8f;
                    let v223 = bitcast<u32>(v222);
                    let v224 = v223 | v209;
                    let v225 = bitcast<f32>(v224);
                    p84 = v225;
                    break;
                  }
                  let v226 = v211 + 112u;
                  let v227 = v226 << 23u;
                  let v228 = v209 | v227;
                  let v229 = v212 << 13u;
                  let v230 = v228 | v229;
                  let v231 = bitcast<f32>(v230);
                  p84 = v231;
                  break;
                }
                p85 = p84;
                break;
              }
              let v232 = (v111 == 2u);
              if v232 {
                let v233 = p83 << 16u;
                let v234 = bitcast<f32>(v233);
                p85 = v234;
                break;
              }
              let v235 = bitcast<f32>(p83);
              p85 = v235;
              break;
            }
            let v236 = p72 + 1u;
            let v237 = pp[0][2];
            let v238 = (v237 == 0u);
            if v238 {
              let v239 = bitcast<u32>(p85);
              let v240 = v239 & 2139095040u;
              let v241 = (v240 == 2139095040u);
              if v241 {
                let v242 = v239 & 8388607u;
                let v243 = (v242 != 0u);
                p86 = v243;
              } else {
                p86 = v241;
              }
              let v244 = !p86;
              if v244 {
                let v245 = !p69;
                if v245 {
                  p87 = v245;
                } else {
                  let v246 = (p85 > p68);
                  p87 = v246;
                }
                if p87 {
                  p88 = p85;
                } else {
                  p88 = p68;
                }
                p89 = p88;
                p90 = true;
                p91 = false;
              } else {
                p89 = p68;
                p90 = p69;
                p91 = p70;
              }
              p92 = p89;
              p93 = p90;
              p94 = p91;
              p95 = p71;
            } else {
              let v247 = p71 + p85;
              p92 = p68;
              p93 = p69;
              p94 = p70;
              p95 = v247;
            }
            p96 = p92;
            p97 = p93;
            p98 = p94;
            p99 = p95;
            p100 = v236;
            continuing {
              v248 = p74 + 1u;
              p68 = p96;
              p69 = p97;
              p70 = p98;
              p71 = p99;
              p72 = p100;
              p73 = p77;
              p74 = v248;
            }
          }
          continuing {
            let v249 = p63 + 1u;
            p57 = p68;
            p58 = p69;
            p59 = p70;
            p60 = p71;
            p61 = p72;
            p62 = p73;
            p63 = v249;
          }
        }
        let v250 = pp[0][2];
        let v251 = (v250 == 0u);
        if v251 {
          let v252 = (p61 == 0u);
          if v252 {
            let v253 = (v111 == 1u);
            if v253 {
              p65 = -65504.0f;
            } else {
              p65 = -3.4028234663852885981170418348451692544e38f;
            }
            p101 = p65;
            break;
          }
          if p59 {
            p101 = bitcast<f32>(const_bits_7fc00000);
            break;
          }
          p101 = p57;
          break;
        }
        let v254 = (v250 == 2u);
        if v254 {
          p64 = p62;
        } else {
          p64 = p61;
        }
        let v255 = (p61 == 0u);
        if v255 {
          p101 = bitcast<f32>(const_bits_7fc00000);
          break;
        }
        let v256 = f32(p64);
        let v257 = p60 / v256;
        p101 = v257;
        break;
      }
      let v258 = bitcast<u32>(p101);
      PO[(v118 * 4u) >> 2u] = v258;
      break;
    }
    let v259 = pp[5][0];
    let v260 = v259 / 2u;
    let v261 = v110 + v260;
    let v262 = v261 * 2u;
    let v263 = pp[0][0];
    let v264 = v259 + v263;
    let v265 = (v262 >= v264);
    if v265 {
      break;
    }
    let v266 = v261 * 4u;
    let v267 = v266 >> 2u;
    let v268 = PO[(v267 * 4u) >> 2u];
    p1 = v268;
    p2 = 0u;
    loop {
      let v269 = (p2 < 2u);
      if !(v269) {
        break;
      }
      let v270 = v262 + p2;
      let v271 = i32(v270);
      let v272 = i32(v259);
      let v273 = v271 - v272;
      let v274 = (v273 < 0i);
      if v274 {
        p3 = v274;
      } else {
        let v275 = i32(v263);
        let v276 = (v273 >= v275);
        p3 = v276;
      }
      if p3 {
        p56 = p1;
        continue;
      }
      let v277 = u32(v273);
      loop {
        let v278 = pp[4][2];
        let v279 = v277 % v278;
        let v280 = v277 / v278;
        let v281 = pp[4][1];
        let v282 = v280 % v281;
        let v283 = v280 / v281;
        let v284 = pp[4][3];
        let v285 = pp[1][1];
        let v286 = v283 * v285;
        let v287 = pp[1][2];
        let v288 = v286 * v287;
        let v289 = v284 + v288;
        let v290 = pp[2][1];
        let v291 = v282 * v290;
        let v292 = i32(v291);
        let v293 = pp[3][1];
        let v294 = i32(v293);
        let v295 = v292 - v294;
        let v296 = pp[2][2];
        let v297 = v279 * v296;
        let v298 = i32(v297);
        let v299 = pp[3][2];
        let v300 = i32(v299);
        let v301 = v298 - v300;
        p4 = -3.4028234663852885981170418348451692544e38f;
        p5 = false;
        p6 = true;
        p7 = 0.0f;
        p8 = 0u;
        p9 = 0u;
        p10 = 0u;
        loop {
          let v302 = pp[1][3];
          let v303 = (p10 < v302);
          if !(v303) {
            break;
          }
          let v304 = pp[2][3];
          let v305 = p10 * v304;
          let v306 = i32(v305);
          let v307 = v295 + v306;
          let v308 = -v294;
          let v309 = (v307 >= v308);
          if v309 {
            let v310 = pp[3][3];
            let v311 = v285 + v310;
            let v312 = i32(v311);
            let v313 = (v307 < v312);
            p13 = v313;
          } else {
            p13 = v309;
          }
          let v314 = (v307 >= 0i);
          if v314 {
            let v315 = i32(v285);
            let v316 = (v307 < v315);
            p14 = v316;
          } else {
            p14 = v314;
          }
          p15 = p4;
          p16 = p5;
          p17 = p6;
          p18 = p7;
          p19 = p8;
          p20 = p9;
          p21 = 0u;
          loop {
            let v317 = pp[2][0];
            let v318 = (p21 < v317);
            if !(v318) {
              break;
            }
            let v319 = pp[3][0];
            let v320 = p21 * v319;
            let v321 = i32(v320);
            let v322 = v301 + v321;
            if p13 {
              let v323 = -v300;
              let v324 = (v322 >= v323);
              p22 = v324;
            } else {
              p22 = p13;
            }
            if p22 {
              let v325 = pp[4][0];
              let v326 = v287 + v325;
              let v327 = i32(v326);
              let v328 = (v322 < v327);
              p23 = v328;
            } else {
              p23 = p22;
            }
            if p23 {
              let v329 = p20 + 1u;
              p24 = v329;
            } else {
              p24 = p20;
            }
            let v330 = !p14;
            if v330 {
              p25 = v330;
            } else {
              let v331 = (v322 < 0i);
              p25 = v331;
            }
            if p25 {
              p26 = p25;
            } else {
              let v332 = i32(v287);
              let v333 = (v322 >= v332);
              p26 = v333;
            }
            if p26 {
              p43 = p15;
              p44 = p16;
              p45 = p17;
              p46 = p18;
              p47 = p19;
              continue;
            }
            let v334 = u32(v307);
            let v335 = v334 * v287;
            let v336 = v289 + v335;
            let v337 = u32(v322);
            let v338 = v336 + v337;
            loop {
              v339 = (v111 == 1u);
              if v339 {
                p27 = v339;
              } else {
                let v340 = (v111 == 2u);
                p27 = v340;
              }
              if p27 {
                p29 = 2u;
                break;
              }
              let v341 = (v111 == 6u);
              if v341 {
                p28 = v341;
              } else {
                let v342 = (v111 == 7u);
                p28 = v342;
              }
              if p28 {
                p29 = 1u;
                break;
              }
              let v343 = (v111 == 5u);
              if v343 {
                p29 = 8u;
                break;
              }
              p29 = 4u;
              break;
            }
            loop {
              let v344 = (p29 == 4u);
              if v344 {
                let v345 = v338 * 4u;
                let v346 = v345 >> 2u;
                let v347 = PX[(v346 * 4u) >> 2u];
                p30 = v347;
                break;
              }
              let v348 = (p29 == 2u);
              if v348 {
                let v349 = v338 >> 1u;
                let v350 = v349 * 4u;
                let v351 = v350 >> 2u;
                let v352 = PX[(v351 * 4u) >> 2u];
                let v353 = v338 & 1u;
                let v354 = v353 * 16u;
                let v355 = v354 & 31u;
                let v356 = v352 >> v355;
                let v357 = v356 & 65535u;
                p30 = v357;
                break;
              }
              let v358 = v338 >> 2u;
              let v359 = v358 * 4u;
              let v360 = v359 >> 2u;
              let v361 = PX[(v360 * 4u) >> 2u];
              let v362 = v338 & 3u;
              let v363 = v362 * 8u;
              let v364 = v363 & 31u;
              let v365 = v361 >> v364;
              let v366 = v365 & 255u;
              p30 = v366;
              break;
            }
            loop {
              if v339 {
                loop {
                  let v367 = p30 & 32768u;
                  let v368 = v367 << 16u;
                  let v369 = p30 >> 10u;
                  let v370 = v369 & 31u;
                  let v371 = p30 & 1023u;
                  let v372 = (v370 == 31u);
                  if v372 {
                    let v373 = v368 | 2139095040u;
                    let v374 = v371 << 13u;
                    let v375 = v373 | v374;
                    let v376 = bitcast<f32>(v375);
                    p31 = v376;
                    break;
                  }
                  let v377 = (v370 == 0u);
                  if v377 {
                    let v378 = (v371 == 0u);
                    if v378 {
                      let v379 = bitcast<f32>(v368);
                      p31 = v379;
                      break;
                    }
                    let v380 = f32(v371);
                    let v381 = v380 * 5.9604645E-8f;
                    let v382 = bitcast<u32>(v381);
                    let v383 = v382 | v368;
                    let v384 = bitcast<f32>(v383);
                    p31 = v384;
                    break;
                  }
                  let v385 = v370 + 112u;
                  let v386 = v385 << 23u;
                  let v387 = v368 | v386;
                  let v388 = v371 << 13u;
                  let v389 = v387 | v388;
                  let v390 = bitcast<f32>(v389);
                  p31 = v390;
                  break;
                }
                p32 = p31;
                break;
              }
              let v391 = (v111 == 2u);
              if v391 {
                let v392 = p30 << 16u;
                let v393 = bitcast<f32>(v392);
                p32 = v393;
                break;
              }
              let v394 = bitcast<f32>(p30);
              p32 = v394;
              break;
            }
            let v395 = p19 + 1u;
            let v396 = pp[0][2];
            let v397 = (v396 == 0u);
            if v397 {
              let v398 = bitcast<u32>(p32);
              let v399 = v398 & 2139095040u;
              let v400 = (v399 == 2139095040u);
              if v400 {
                let v401 = v398 & 8388607u;
                let v402 = (v401 != 0u);
                p33 = v402;
              } else {
                p33 = v400;
              }
              let v403 = !p33;
              if v403 {
                let v404 = !p16;
                if v404 {
                  p34 = v404;
                } else {
                  let v405 = (p32 > p15);
                  p34 = v405;
                }
                if p34 {
                  p35 = p32;
                } else {
                  p35 = p15;
                }
                p36 = p35;
                p37 = true;
                p38 = false;
              } else {
                p36 = p15;
                p37 = p16;
                p38 = p17;
              }
              p39 = p36;
              p40 = p37;
              p41 = p38;
              p42 = p18;
            } else {
              let v406 = p18 + p32;
              p39 = p15;
              p40 = p16;
              p41 = p17;
              p42 = v406;
            }
            p43 = p39;
            p44 = p40;
            p45 = p41;
            p46 = p42;
            p47 = v395;
            continuing {
              v407 = p21 + 1u;
              p15 = p43;
              p16 = p44;
              p17 = p45;
              p18 = p46;
              p19 = p47;
              p20 = p24;
              p21 = v407;
            }
          }
          continuing {
            let v408 = p10 + 1u;
            p4 = p15;
            p5 = p16;
            p6 = p17;
            p7 = p18;
            p8 = p19;
            p9 = p20;
            p10 = v408;
          }
        }
        let v409 = pp[0][2];
        let v410 = (v409 == 0u);
        if v410 {
          let v411 = (p8 == 0u);
          if v411 {
            let v412 = (v111 == 1u);
            if v412 {
              p12 = -65504.0f;
            } else {
              p12 = -3.4028234663852885981170418348451692544e38f;
            }
            p48 = p12;
            break;
          }
          if p6 {
            p48 = bitcast<f32>(const_bits_7fc00000);
            break;
          }
          p48 = p4;
          break;
        }
        let v413 = (v409 == 2u);
        if v413 {
          p11 = p9;
        } else {
          p11 = p8;
        }
        let v414 = (p8 == 0u);
        if v414 {
          p48 = bitcast<f32>(const_bits_7fc00000);
          break;
        }
        let v415 = f32(p11);
        let v416 = p7 / v415;
        p48 = v416;
        break;
      }
      loop {
        let v417 = bitcast<u32>(p48);
        let v418 = v417 >> 16u;
        let v419 = v418 & 32768u;
        let v420 = v417 & 2147483647u;
        let v421 = (v420 > 2139095040u);
        if v421 {
          let v422 = v419 | 32256u;
          p55 = v422;
          break;
        }
        let v423 = (v420 >= 1199566848u);
        if v423 {
          let v424 = v419 | 31744u;
          p55 = v424;
          break;
        }
        let v425 = (v420 < 855638017u);
        if v425 {
          p55 = v419;
          break;
        }
        let v426 = v420 >> 23u;
        let v427 = (v426 < 113u);
        if v427 {
          let v428 = v420 & 8388607u;
          let v429 = v428 | 8388608u;
          let v430 = 126u - v426;
          let v431 = v430 & 31u;
          let v432 = v429 >> v431;
          let v433 = 1u << v431;
          let v434 = v433 - 1u;
          let v435 = v429 & v434;
          let v436 = v430 - 1u;
          let v437 = v436 & 31u;
          let v438 = 1u << v437;
          let v439 = (v435 > v438);
          if v439 {
            p53 = v439;
          } else {
            let v440 = (v435 == v438);
            if v440 {
              let v441 = v432 & 1u;
              let v442 = (v441 != 0u);
              p52 = v442;
            } else {
              p52 = v440;
            }
            p53 = p52;
          }
          if p53 {
            let v443 = v432 + 1u;
            p54 = v443;
          } else {
            p54 = v432;
          }
          let v444 = v419 | p54;
          p55 = v444;
          break;
        }
        let v445 = v420 & 8388607u;
        let v446 = v426 - 112u;
        let v447 = v446 << 10u;
        let v448 = v445 >> 13u;
        let v449 = v447 | v448;
        let v450 = v445 & 8191u;
        let v451 = (v450 > 4096u);
        if v451 {
          p50 = v451;
        } else {
          let v452 = (v450 == 4096u);
          if v452 {
            let v453 = v449 & 1u;
            let v454 = (v453 != 0u);
            p49 = v454;
          } else {
            p49 = v452;
          }
          p50 = p49;
        }
        if p50 {
          let v455 = v449 + 1u;
          p51 = v455;
        } else {
          p51 = v449;
        }
        let v456 = v419 | p51;
        p55 = v456;
        break;
      }
      let v457 = p2 * 16u;
      let v458 = v457 & 31u;
      let v459 = 65535u << v458;
      let v460 = ~v459;
      let v461 = p1 & v460;
      let v462 = p55 << v458;
      let v463 = v462 & v459;
      let v464 = v461 | v463;
      p56 = v464;
      continuing {
        v465 = p2 + 1u;
        p1 = p56;
        p2 = v465;
      }
    }
    PO[(v267 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
