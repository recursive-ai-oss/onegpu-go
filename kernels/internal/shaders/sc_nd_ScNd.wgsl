var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
@group(0) @binding(4) var<uniform> np: array<vec4<u32>, 7>;
@group(0) @binding(0) var<storage, read_write> NO: array<atomic<u32>>;
@group(0) @binding(1) var<storage, read_write> NI: array<u32>;
@group(0) @binding(2) var<storage, read_write> NU: array<u32>;
@group(0) @binding(3) var<storage, read_write> NS: array<atomic<u32>>;

@compute @workgroup_size(256, 1, 1)
fn ScNd(@builtin(workgroup_id) a_ScNd_gid: vec3<u32>, @builtin(local_invocation_id) a_ScNd_tid: vec3<u32>) {
  var p1: bool;
  var p2: u32;
  var p3: u32;
  var p4: u32;
  var p5: bool;
  var p6: i32;
  var p7: i32;
  var p8: i32;
  var p9: bool;
  var p10: bool;
  var p11: bool;
  var p12: f32;
  var p13: f32;
  var p14: f32;
  var p15: u32;
  var p16: f32;
  var p17: f32;
  var p18: bool;
  var p19: bool;
  var p20: bool;
  var p21: f32;
  var p22: f32;
  var p23: f32;
  var p24: bool;
  var p25: bool;
  var p26: u32;
  var p27: bool;
  var p28: bool;
  var p29: u32;
  var p30: u32;
  var p31: u32;
  var p32: bool;
  var p33: bool;
  var p34: bool;
  var p35: u32;
  var p36: u32;
  var p37: bool;
  var p38: bool;
  var p39: bool;
  var p40: u32;
  var p41: u32;
  var p42: u32;
  var p43: u32;
  var p44: u32;
  var p45: u32;
  var p46: bool;
  var p47: i32;
  var p48: bool;
  var p49: u32;
  var p50: u32;
  var p51: bool;
  var p52: u32;
  var p53: bool;
  var p54: u32;
  var p55: u32;
  var p56: bool;
  var p57: i32;
  var p58: i32;
  var p59: i32;
  var p60: bool;
  var p61: bool;
  var p62: bool;
  var p63: f32;
  var p64: f32;
  var p65: f32;
  var p66: u32;
  var p67: f32;
  var p68: f32;
  var p69: bool;
  var p70: bool;
  var p71: bool;
  var p72: f32;
  var p73: f32;
  var p74: f32;
  var p75: bool;
  var p76: bool;
  var p77: u32;
  var p78: bool;
  var p79: bool;
  var p80: u32;
  var p81: u32;
  var p82: u32;
  var p83: bool;
  var p84: bool;
  var p85: bool;
  var p86: u32;
  var p87: u32;
  var p88: bool;
  var p89: bool;
  var p90: bool;
  var p91: u32;
  var p92: u32;
  var p93: u32;
  var p94: u32;
  var p95: u32;
  var p96: u32;
  var p97: bool;
  var p98: i32;
  var p99: bool;
  var p100: u32;
  var p101: u32;
  var p102: bool;
  var p103: u32;
  var p104: bool;
  var v253: u32;
  var v549: u32;
  let v104 = a_ScNd_gid;
  let v105 = a_ScNd_tid;
  loop {
    let v106 = np[2][0];
    let v107 = v104[1];
    let v108 = v107 * v106;
    let v109 = v104[0];
    let v110 = v108 + v109;
    let v111 = v110 * 256u;
    let v112 = v105[0];
    let v113 = v111 + v112;
    let v114 = (v113 == 0u);
    if v114 {
      let v115 = np[2][1];
      let v116 = (v115 != 0u);
      p1 = v116;
    } else {
      p1 = v114;
    }
    if p1 {
      let v117 = np[2][1];
      atomicStore(&NS[1], v117);
    }
    let v118 = np[0][1];
    let v119 = (v113 >= v118);
    if v119 {
      break;
    }
    let v120 = np[0][0];
    let v121 = (v120 == 1u);
    if v121 {
      let v122 = np[3][0];
      let v123 = v113 / v122;
      let v124 = v113 % v122;
      loop {
        p54 = 0u;
        p55 = 0u;
        loop {
          let v125 = (p55 < 6u);
          if !(v125) {
            p56 = false;
            break;
          }
          let v126 = np[2][2];
          let v127 = (p55 < v126);
          if v127 {
            let v128 = np[1][0];
            let v129 = np[1][1];
            let v130 = v123 * v126;
            let v131 = v129 + v130;
            let v132 = v131 + p55;
            loop {
              let v133 = (v128 == 8u);
              if v133 {
                let v134 = v132 * 8u;
                let v135 = v134 >> 2u;
                let v136 = NI[(v135 * 4u) >> 2u];
                let v137 = v134 + 4u;
                let v138 = v137 >> 2u;
                let v139 = NI[(v138 * 4u) >> 2u];
                let v140 = i32(v136);
                let v141 = v136 & 2147483648u;
                let v142 = (v141 != 0u);
                if v142 {
                  p96 = 4294967295u;
                } else {
                  p96 = 0u;
                }
                let v143 = (v139 == p96);
                p97 = v143;
                p98 = v140;
                break;
              }
              let v144 = v132 * 4u;
              let v145 = v144 >> 2u;
              let v146 = NI[(v145 * 4u) >> 2u];
              let v147 = i32(v146);
              p97 = true;
              p98 = v147;
              break;
            }
            let v148 = !p97;
            if v148 {
              p101 = u32();
              p102 = v148;
            } else {
              let v149 = np[(p55 * 4u + 56u) >> 4u][((p55 * 4u + 56u) >> 2u) & 3u];
              loop {
                let v150 = i32(v149);
                let v151 = (p98 < 0i);
                if v151 {
                  let v152 = -v150;
                  let v153 = (p98 < v152);
                  if v153 {
                    p99 = false;
                    p100 = 0u;
                    break;
                  }
                  let v154 = p98 + v150;
                  let v155 = u32(v154);
                  p99 = true;
                  p100 = v155;
                  break;
                }
                let v156 = (p98 >= v150);
                if v156 {
                  p99 = false;
                  p100 = 0u;
                  break;
                }
                let v157 = u32(p98);
                p99 = true;
                p100 = v157;
                break;
              }
              let v158 = !p99;
              p101 = p100;
              p102 = v158;
            }
            if p102 {
              let v159 = (v124 == 0u);
              if v159 {
                let v160 = np[2][1];
                let v161 = (v160 != 0u);
                p104 = v161;
              } else {
                p104 = v159;
              }
              if p104 {
                let v162 = v130 + p55;
                let v163 = atomicMin(&NS[0], v162);
              }
              p56 = true;
              break;
            }
            let v164 = np[(p55 * 4u + 80u) >> 4u][((p55 * 4u + 80u) >> 2u) & 3u];
            let v165 = p101 * v164;
            let v166 = p54 + v165;
            p103 = v166;
          } else {
            p103 = p54;
          }
          continuing {
            let v167 = p55 + 1u;
            p54 = p103;
            p55 = v167;
          }
        }
        if p56 {
          break;
        }
        let v168 = np[0][2];
        let v169 = np[0][3];
        let v170 = np[1][3];
        let v171 = v170 + p54;
        let v172 = v171 + v124;
        let v173 = np[1][2];
        let v174 = v123 * v122;
        let v175 = v173 + v174;
        let v176 = v175 + v124;
        loop {
          let v177 = (v168 == 5u);
          if v177 {
            let v178 = v176 * 8u;
            let v179 = v178 >> 2u;
            let v180 = NU[(v179 * 4u) >> 2u];
            let v181 = v178 + 4u;
            let v182 = v181 >> 2u;
            let v183 = NU[(v182 * 4u) >> 2u];
            let v184 = (v169 == 0u);
            if v184 {
              let v185 = v172 * 8u;
              let v186 = v185 >> 2u;
              atomicStore(&NO[(v186 * 4u) >> 2u], v180);
              let v187 = v185 + 4u;
              let v188 = v187 >> 2u;
              atomicStore(&NO[(v188 * 4u) >> 2u], v183);
              break;
            }
            let v189 = v172 * 8u;
            let v190 = v189 >> 2u;
            let v191 = atomicLoad(&NO[(v190 * 4u) >> 2u]);
            let v192 = v189 + 4u;
            let v193 = v192 >> 2u;
            let v194 = atomicLoad(&NO[(v193 * 4u) >> 2u]);
            loop {
              let v195 = (v169 == 1u);
              if v195 {
                let v196 = v191 + v180;
                let v197 = v194 + v183;
                let v198 = (v196 < v191);
                if v198 {
                  p93 = 1u;
                } else {
                  p93 = 0u;
                }
                let v199 = v197 + p93;
                p94 = v196;
                p95 = v199;
                break;
              }
              let v200 = (v169 == 2u);
              if v200 {
                let v201 = v191 & 65535u;
                let v202 = v191 >> 16u;
                let v203 = v180 & 65535u;
                let v204 = v180 >> 16u;
                let v205 = v201 * v203;
                let v206 = v201 * v204;
                let v207 = v202 * v203;
                let v208 = v202 * v204;
                let v209 = v205 >> 16u;
                let v210 = v206 & 65535u;
                let v211 = v209 + v210;
                let v212 = v207 & 65535u;
                let v213 = v211 + v212;
                let v214 = v205 & 65535u;
                let v215 = v213 << 16u;
                let v216 = v214 | v215;
                let v217 = v206 >> 16u;
                let v218 = v208 + v217;
                let v219 = v207 >> 16u;
                let v220 = v218 + v219;
                let v221 = v213 >> 16u;
                let v222 = v220 + v221;
                let v223 = v191 * v183;
                let v224 = v194 * v180;
                let v225 = v223 + v224;
                let v226 = v222 + v225;
                p94 = v216;
                p95 = v226;
                break;
              }
              let v227 = (v169 == 3u);
              if v227 {
                loop {
                  let v228 = v183 & 2147483648u;
                  let v229 = (v228 != 0u);
                  let v230 = v194 & 2147483648u;
                  let v231 = (v230 != 0u);
                  let v232 = (v229 != v231);
                  if v232 {
                    p90 = v229;
                    break;
                  }
                  let v233 = (v183 < v194);
                  if v233 {
                    p89 = v233;
                  } else {
                    let v234 = (v183 == v194);
                    if v234 {
                      let v235 = (v180 < v191);
                      p88 = v235;
                    } else {
                      p88 = v234;
                    }
                    p89 = p88;
                  }
                  p90 = p89;
                  break;
                }
                if p90 {
                  p91 = v180;
                  p92 = v183;
                } else {
                  p91 = v191;
                  p92 = v194;
                }
                p94 = p91;
                p95 = p92;
                break;
              }
              loop {
                let v236 = v194 & 2147483648u;
                let v237 = (v236 != 0u);
                let v238 = v183 & 2147483648u;
                let v239 = (v238 != 0u);
                let v240 = (v237 != v239);
                if v240 {
                  p85 = v237;
                  break;
                }
                let v241 = (v194 < v183);
                if v241 {
                  p84 = v241;
                } else {
                  let v242 = (v194 == v183);
                  if v242 {
                    let v243 = (v191 < v180);
                    p83 = v243;
                  } else {
                    p83 = v242;
                  }
                  p84 = p83;
                }
                p85 = p84;
                break;
              }
              if p85 {
                p86 = v180;
                p87 = v183;
              } else {
                p86 = v191;
                p87 = v194;
              }
              p94 = p86;
              p95 = p87;
              break;
            }
            atomicStore(&NO[(v190 * 4u) >> 2u], p94);
            atomicStore(&NO[(v193 * 4u) >> 2u], p95);
            break;
          }
          let v244 = (v168 == 1u);
          if v244 {
            loop {
              let v245 = v176 >> 1u;
              let v246 = v245 * 4u;
              let v247 = v246 >> 2u;
              let v248 = NU[(v247 * 4u) >> 2u];
              let v249 = v176 & 1u;
              let v250 = v249 * 16u;
              let v251 = v250 & 31u;
              let v252 = v248 >> v251;
              v253 = v252 & 65535u;
              break;
            }
            let v254 = v172 & 1u;
            let v255 = v172 >> 1u;
            let v256 = v255 * 4u;
            p66 = 0u;
            loop {
              let v257 = (p66 < 1000000u);
              if !(v257) {
                break;
              }
              let v258 = v256 >> 2u;
              let v259 = atomicLoad(&NO[(v258 * 4u) >> 2u]);
              let v260 = v254 * 16u;
              let v261 = v260 & 31u;
              let v262 = v259 >> v261;
              let v263 = v262 & 65535u;
              let v264 = (v169 != 0u);
              if v264 {
                loop {
                  let v265 = v263 & 32768u;
                  let v266 = v265 << 16u;
                  let v267 = v263 >> 10u;
                  let v268 = v267 & 31u;
                  let v269 = v263 & 1023u;
                  let v270 = (v268 == 31u);
                  if v270 {
                    let v271 = v266 | 2139095040u;
                    let v272 = v269 << 13u;
                    let v273 = v271 | v272;
                    let v274 = bitcast<f32>(v273);
                    p67 = v274;
                    break;
                  }
                  let v275 = (v268 == 0u);
                  if v275 {
                    let v276 = (v269 == 0u);
                    if v276 {
                      let v277 = bitcast<f32>(v266);
                      p67 = v277;
                      break;
                    }
                    let v278 = f32(v269);
                    let v279 = v278 * 5.9604645E-8f;
                    let v280 = bitcast<u32>(v279);
                    let v281 = v280 | v266;
                    let v282 = bitcast<f32>(v281);
                    p67 = v282;
                    break;
                  }
                  let v283 = v268 + 112u;
                  let v284 = v283 << 23u;
                  let v285 = v266 | v284;
                  let v286 = v269 << 13u;
                  let v287 = v285 | v286;
                  let v288 = bitcast<f32>(v287);
                  p67 = v288;
                  break;
                }
                loop {
                  let v289 = v253 & 32768u;
                  let v290 = v289 << 16u;
                  let v291 = v253 >> 10u;
                  let v292 = v291 & 31u;
                  let v293 = v253 & 1023u;
                  let v294 = (v292 == 31u);
                  if v294 {
                    let v295 = v290 | 2139095040u;
                    let v296 = v293 << 13u;
                    let v297 = v295 | v296;
                    let v298 = bitcast<f32>(v297);
                    p68 = v298;
                    break;
                  }
                  let v299 = (v292 == 0u);
                  if v299 {
                    let v300 = (v293 == 0u);
                    if v300 {
                      let v301 = bitcast<f32>(v290);
                      p68 = v301;
                      break;
                    }
                    let v302 = f32(v293);
                    let v303 = v302 * 5.9604645E-8f;
                    let v304 = bitcast<u32>(v303);
                    let v305 = v304 | v290;
                    let v306 = bitcast<f32>(v305);
                    p68 = v306;
                    break;
                  }
                  let v307 = v292 + 112u;
                  let v308 = v307 << 23u;
                  let v309 = v290 | v308;
                  let v310 = v293 << 13u;
                  let v311 = v309 | v310;
                  let v312 = bitcast<f32>(v311);
                  p68 = v312;
                  break;
                }
                loop {
                  let v313 = (v169 == 1u);
                  if v313 {
                    let v314 = p67 + p68;
                    p74 = v314;
                    break;
                  }
                  let v315 = (v169 == 2u);
                  if v315 {
                    let v316 = p67 * p68;
                    p74 = v316;
                    break;
                  }
                  let v317 = bitcast<u32>(p67);
                  let v318 = v317 & 2139095040u;
                  let v319 = (v318 == 2139095040u);
                  if v319 {
                    let v320 = v317 & 8388607u;
                    let v321 = (v320 != 0u);
                    p69 = v321;
                  } else {
                    p69 = v319;
                  }
                  if p69 {
                    p71 = p69;
                  } else {
                    let v322 = bitcast<u32>(p68);
                    let v323 = v322 & 2139095040u;
                    let v324 = (v323 == 2139095040u);
                    if v324 {
                      let v325 = v322 & 8388607u;
                      let v326 = (v325 != 0u);
                      p70 = v326;
                    } else {
                      p70 = v324;
                    }
                    p71 = p70;
                  }
                  if p71 {
                    p74 = bitcast<f32>(const_bits_7fc00000);
                    break;
                  }
                  let v327 = (v169 == 3u);
                  if v327 {
                    let v328 = (p68 < p67);
                    if v328 {
                      p73 = p68;
                    } else {
                      p73 = p67;
                    }
                    p74 = p73;
                    break;
                  }
                  let v329 = (p68 > p67);
                  if v329 {
                    p72 = p68;
                  } else {
                    p72 = p67;
                  }
                  p74 = p72;
                  break;
                }
                loop {
                  let v330 = bitcast<u32>(p74);
                  let v331 = v330 >> 16u;
                  let v332 = v331 & 32768u;
                  let v333 = v330 & 2147483647u;
                  let v334 = (v333 > 2139095040u);
                  if v334 {
                    let v335 = v332 | 32256u;
                    p81 = v335;
                    break;
                  }
                  let v336 = (v333 >= 1199566848u);
                  if v336 {
                    let v337 = v332 | 31744u;
                    p81 = v337;
                    break;
                  }
                  let v338 = (v333 < 855638017u);
                  if v338 {
                    p81 = v332;
                    break;
                  }
                  let v339 = v333 >> 23u;
                  let v340 = (v339 < 113u);
                  if v340 {
                    let v341 = v333 & 8388607u;
                    let v342 = v341 | 8388608u;
                    let v343 = 126u - v339;
                    let v344 = v343 & 31u;
                    let v345 = v342 >> v344;
                    let v346 = 1u << v344;
                    let v347 = v346 - 1u;
                    let v348 = v342 & v347;
                    let v349 = v343 - 1u;
                    let v350 = v349 & 31u;
                    let v351 = 1u << v350;
                    let v352 = (v348 > v351);
                    if v352 {
                      p79 = v352;
                    } else {
                      let v353 = (v348 == v351);
                      if v353 {
                        let v354 = v345 & 1u;
                        let v355 = (v354 != 0u);
                        p78 = v355;
                      } else {
                        p78 = v353;
                      }
                      p79 = p78;
                    }
                    if p79 {
                      let v356 = v345 + 1u;
                      p80 = v356;
                    } else {
                      p80 = v345;
                    }
                    let v357 = v332 | p80;
                    p81 = v357;
                    break;
                  }
                  let v358 = v333 & 8388607u;
                  let v359 = v339 - 112u;
                  let v360 = v359 << 10u;
                  let v361 = v358 >> 13u;
                  let v362 = v360 | v361;
                  let v363 = v358 & 8191u;
                  let v364 = (v363 > 4096u);
                  if v364 {
                    p76 = v364;
                  } else {
                    let v365 = (v363 == 4096u);
                    if v365 {
                      let v366 = v362 & 1u;
                      let v367 = (v366 != 0u);
                      p75 = v367;
                    } else {
                      p75 = v365;
                    }
                    p76 = p75;
                  }
                  if p76 {
                    let v368 = v362 + 1u;
                    p77 = v368;
                  } else {
                    p77 = v362;
                  }
                  let v369 = v332 | p77;
                  p81 = v369;
                  break;
                }
                p82 = p81;
              } else {
                p82 = v253;
              }
              let v370 = 65535u << v261;
              let v371 = ~v370;
              let v372 = v259 & v371;
              let v373 = p82 << v261;
              let v374 = v373 & v370;
              let v375 = v372 | v374;
              var v376: u32;
              loop {
                let v377 = atomicCompareExchangeWeak(&NO[(v258 * 4u) >> 2u], v259, v375);
                if v377.exchanged || v377.old_value != v259 {
                  v376 = v377.old_value;
                  break;
                }
              }
              let v378 = v376;
              let v379 = (v378 == v259);
              if v379 {
                break;
              }
              continuing {
                let v380 = p66 + 1u;
                p66 = v380;
              }
            }
            break;
          }
          let v381 = v176 * 4u;
          let v382 = v381 >> 2u;
          let v383 = NU[(v382 * 4u) >> 2u];
          let v384 = (v169 == 0u);
          if v384 {
            let v385 = v172 * 4u;
            let v386 = v385 >> 2u;
            atomicStore(&NO[(v386 * 4u) >> 2u], v383);
            break;
          }
          let v387 = v172 * 4u;
          let v388 = v387 >> 2u;
          let v389 = atomicLoad(&NO[(v388 * 4u) >> 2u]);
          let v390 = (v168 == 0u);
          if v390 {
            let v391 = bitcast<f32>(v389);
            let v392 = bitcast<f32>(v383);
            loop {
              let v393 = (v169 == 1u);
              if v393 {
                let v394 = v391 + v392;
                p65 = v394;
                break;
              }
              let v395 = (v169 == 2u);
              if v395 {
                let v396 = v391 * v392;
                p65 = v396;
                break;
              }
              let v397 = v389 & 2139095040u;
              let v398 = (v397 == 2139095040u);
              if v398 {
                let v399 = v389 & 8388607u;
                let v400 = (v399 != 0u);
                p60 = v400;
              } else {
                p60 = v398;
              }
              if p60 {
                p62 = p60;
              } else {
                let v401 = v383 & 2139095040u;
                let v402 = (v401 == 2139095040u);
                if v402 {
                  let v403 = v383 & 8388607u;
                  let v404 = (v403 != 0u);
                  p61 = v404;
                } else {
                  p61 = v402;
                }
                p62 = p61;
              }
              if p62 {
                p65 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v405 = (v169 == 3u);
              if v405 {
                let v406 = (v392 < v391);
                if v406 {
                  p64 = v392;
                } else {
                  p64 = v391;
                }
                p65 = p64;
                break;
              }
              let v407 = (v392 > v391);
              if v407 {
                p63 = v392;
              } else {
                p63 = v391;
              }
              p65 = p63;
              break;
            }
            let v408 = bitcast<u32>(p65);
            atomicStore(&NO[(v388 * 4u) >> 2u], v408);
          } else {
            let v409 = i32(v389);
            let v410 = i32(v383);
            loop {
              let v411 = (v169 == 1u);
              if v411 {
                let v412 = v409 + v410;
                p59 = v412;
                break;
              }
              let v413 = (v169 == 2u);
              if v413 {
                let v414 = v409 * v410;
                p59 = v414;
                break;
              }
              let v415 = (v169 == 3u);
              if v415 {
                let v416 = (v410 < v409);
                if v416 {
                  p58 = v410;
                } else {
                  p58 = v409;
                }
                p59 = p58;
                break;
              }
              let v417 = (v410 > v409);
              if v417 {
                p57 = v410;
              } else {
                p57 = v409;
              }
              p59 = p57;
              break;
            }
            let v418 = u32(p59);
            atomicStore(&NO[(v388 * 4u) >> 2u], v418);
          }
          break;
        }
        break;
      }
      break;
    }
    p2 = 0u;
    loop {
      let v419 = np[2][3];
      let v420 = (p2 < v419);
      if !(v420) {
        break;
      }
      loop {
        p3 = 0u;
        p4 = 0u;
        loop {
          let v421 = (p4 < 6u);
          if !(v421) {
            p5 = false;
            break;
          }
          let v422 = np[2][2];
          let v423 = (p4 < v422);
          if v423 {
            let v424 = np[1][0];
            let v425 = np[1][1];
            let v426 = p2 * v422;
            let v427 = v425 + v426;
            let v428 = v427 + p4;
            loop {
              let v429 = (v424 == 8u);
              if v429 {
                let v430 = v428 * 8u;
                let v431 = v430 >> 2u;
                let v432 = NI[(v431 * 4u) >> 2u];
                let v433 = v430 + 4u;
                let v434 = v433 >> 2u;
                let v435 = NI[(v434 * 4u) >> 2u];
                let v436 = i32(v432);
                let v437 = v432 & 2147483648u;
                let v438 = (v437 != 0u);
                if v438 {
                  p45 = 4294967295u;
                } else {
                  p45 = 0u;
                }
                let v439 = (v435 == p45);
                p46 = v439;
                p47 = v436;
                break;
              }
              let v440 = v428 * 4u;
              let v441 = v440 >> 2u;
              let v442 = NI[(v441 * 4u) >> 2u];
              let v443 = i32(v442);
              p46 = true;
              p47 = v443;
              break;
            }
            let v444 = !p46;
            if v444 {
              p50 = u32();
              p51 = v444;
            } else {
              let v445 = np[(p4 * 4u + 56u) >> 4u][((p4 * 4u + 56u) >> 2u) & 3u];
              loop {
                let v446 = i32(v445);
                let v447 = (p47 < 0i);
                if v447 {
                  let v448 = -v446;
                  let v449 = (p47 < v448);
                  if v449 {
                    p48 = false;
                    p49 = 0u;
                    break;
                  }
                  let v450 = p47 + v446;
                  let v451 = u32(v450);
                  p48 = true;
                  p49 = v451;
                  break;
                }
                let v452 = (p47 >= v446);
                if v452 {
                  p48 = false;
                  p49 = 0u;
                  break;
                }
                let v453 = u32(p47);
                p48 = true;
                p49 = v453;
                break;
              }
              let v454 = !p48;
              p50 = p49;
              p51 = v454;
            }
            if p51 {
              if v114 {
                let v455 = np[2][1];
                let v456 = (v455 != 0u);
                p53 = v456;
              } else {
                p53 = v114;
              }
              if p53 {
                let v457 = v426 + p4;
                let v458 = atomicMin(&NS[0], v457);
              }
              p5 = true;
              break;
            }
            let v459 = np[(p4 * 4u + 80u) >> 4u][((p4 * 4u + 80u) >> 2u) & 3u];
            let v460 = p50 * v459;
            let v461 = p3 + v460;
            p52 = v461;
          } else {
            p52 = p3;
          }
          continuing {
            let v462 = p4 + 1u;
            p3 = p52;
            p4 = v462;
          }
        }
        if p5 {
          break;
        }
        let v463 = np[0][2];
        let v464 = np[0][3];
        let v465 = np[1][3];
        let v466 = v465 + p3;
        let v467 = v466 + v113;
        let v468 = np[1][2];
        let v469 = np[3][0];
        let v470 = p2 * v469;
        let v471 = v468 + v470;
        let v472 = v471 + v113;
        loop {
          let v473 = (v463 == 5u);
          if v473 {
            let v474 = v472 * 8u;
            let v475 = v474 >> 2u;
            let v476 = NU[(v475 * 4u) >> 2u];
            let v477 = v474 + 4u;
            let v478 = v477 >> 2u;
            let v479 = NU[(v478 * 4u) >> 2u];
            let v480 = (v464 == 0u);
            if v480 {
              let v481 = v467 * 8u;
              let v482 = v481 >> 2u;
              atomicStore(&NO[(v482 * 4u) >> 2u], v476);
              let v483 = v481 + 4u;
              let v484 = v483 >> 2u;
              atomicStore(&NO[(v484 * 4u) >> 2u], v479);
              break;
            }
            let v485 = v467 * 8u;
            let v486 = v485 >> 2u;
            let v487 = atomicLoad(&NO[(v486 * 4u) >> 2u]);
            let v488 = v485 + 4u;
            let v489 = v488 >> 2u;
            let v490 = atomicLoad(&NO[(v489 * 4u) >> 2u]);
            loop {
              let v491 = (v464 == 1u);
              if v491 {
                let v492 = v487 + v476;
                let v493 = v490 + v479;
                let v494 = (v492 < v487);
                if v494 {
                  p42 = 1u;
                } else {
                  p42 = 0u;
                }
                let v495 = v493 + p42;
                p43 = v492;
                p44 = v495;
                break;
              }
              let v496 = (v464 == 2u);
              if v496 {
                let v497 = v487 & 65535u;
                let v498 = v487 >> 16u;
                let v499 = v476 & 65535u;
                let v500 = v476 >> 16u;
                let v501 = v497 * v499;
                let v502 = v497 * v500;
                let v503 = v498 * v499;
                let v504 = v498 * v500;
                let v505 = v501 >> 16u;
                let v506 = v502 & 65535u;
                let v507 = v505 + v506;
                let v508 = v503 & 65535u;
                let v509 = v507 + v508;
                let v510 = v501 & 65535u;
                let v511 = v509 << 16u;
                let v512 = v510 | v511;
                let v513 = v502 >> 16u;
                let v514 = v504 + v513;
                let v515 = v503 >> 16u;
                let v516 = v514 + v515;
                let v517 = v509 >> 16u;
                let v518 = v516 + v517;
                let v519 = v487 * v479;
                let v520 = v490 * v476;
                let v521 = v519 + v520;
                let v522 = v518 + v521;
                p43 = v512;
                p44 = v522;
                break;
              }
              let v523 = (v464 == 3u);
              if v523 {
                loop {
                  let v524 = v479 & 2147483648u;
                  let v525 = (v524 != 0u);
                  let v526 = v490 & 2147483648u;
                  let v527 = (v526 != 0u);
                  let v528 = (v525 != v527);
                  if v528 {
                    p39 = v525;
                    break;
                  }
                  let v529 = (v479 < v490);
                  if v529 {
                    p38 = v529;
                  } else {
                    let v530 = (v479 == v490);
                    if v530 {
                      let v531 = (v476 < v487);
                      p37 = v531;
                    } else {
                      p37 = v530;
                    }
                    p38 = p37;
                  }
                  p39 = p38;
                  break;
                }
                if p39 {
                  p40 = v476;
                  p41 = v479;
                } else {
                  p40 = v487;
                  p41 = v490;
                }
                p43 = p40;
                p44 = p41;
                break;
              }
              loop {
                let v532 = v490 & 2147483648u;
                let v533 = (v532 != 0u);
                let v534 = v479 & 2147483648u;
                let v535 = (v534 != 0u);
                let v536 = (v533 != v535);
                if v536 {
                  p34 = v533;
                  break;
                }
                let v537 = (v490 < v479);
                if v537 {
                  p33 = v537;
                } else {
                  let v538 = (v490 == v479);
                  if v538 {
                    let v539 = (v487 < v476);
                    p32 = v539;
                  } else {
                    p32 = v538;
                  }
                  p33 = p32;
                }
                p34 = p33;
                break;
              }
              if p34 {
                p35 = v476;
                p36 = v479;
              } else {
                p35 = v487;
                p36 = v490;
              }
              p43 = p35;
              p44 = p36;
              break;
            }
            atomicStore(&NO[(v486 * 4u) >> 2u], p43);
            atomicStore(&NO[(v489 * 4u) >> 2u], p44);
            break;
          }
          let v540 = (v463 == 1u);
          if v540 {
            loop {
              let v541 = v472 >> 1u;
              let v542 = v541 * 4u;
              let v543 = v542 >> 2u;
              let v544 = NU[(v543 * 4u) >> 2u];
              let v545 = v472 & 1u;
              let v546 = v545 * 16u;
              let v547 = v546 & 31u;
              let v548 = v544 >> v547;
              v549 = v548 & 65535u;
              break;
            }
            let v550 = v467 & 1u;
            let v551 = v467 >> 1u;
            let v552 = v551 * 4u;
            p15 = 0u;
            loop {
              let v553 = (p15 < 1000000u);
              if !(v553) {
                break;
              }
              let v554 = v552 >> 2u;
              let v555 = atomicLoad(&NO[(v554 * 4u) >> 2u]);
              let v556 = v550 * 16u;
              let v557 = v556 & 31u;
              let v558 = v555 >> v557;
              let v559 = v558 & 65535u;
              let v560 = (v464 != 0u);
              if v560 {
                loop {
                  let v561 = v559 & 32768u;
                  let v562 = v561 << 16u;
                  let v563 = v559 >> 10u;
                  let v564 = v563 & 31u;
                  let v565 = v559 & 1023u;
                  let v566 = (v564 == 31u);
                  if v566 {
                    let v567 = v562 | 2139095040u;
                    let v568 = v565 << 13u;
                    let v569 = v567 | v568;
                    let v570 = bitcast<f32>(v569);
                    p16 = v570;
                    break;
                  }
                  let v571 = (v564 == 0u);
                  if v571 {
                    let v572 = (v565 == 0u);
                    if v572 {
                      let v573 = bitcast<f32>(v562);
                      p16 = v573;
                      break;
                    }
                    let v574 = f32(v565);
                    let v575 = v574 * 5.9604645E-8f;
                    let v576 = bitcast<u32>(v575);
                    let v577 = v576 | v562;
                    let v578 = bitcast<f32>(v577);
                    p16 = v578;
                    break;
                  }
                  let v579 = v564 + 112u;
                  let v580 = v579 << 23u;
                  let v581 = v562 | v580;
                  let v582 = v565 << 13u;
                  let v583 = v581 | v582;
                  let v584 = bitcast<f32>(v583);
                  p16 = v584;
                  break;
                }
                loop {
                  let v585 = v549 & 32768u;
                  let v586 = v585 << 16u;
                  let v587 = v549 >> 10u;
                  let v588 = v587 & 31u;
                  let v589 = v549 & 1023u;
                  let v590 = (v588 == 31u);
                  if v590 {
                    let v591 = v586 | 2139095040u;
                    let v592 = v589 << 13u;
                    let v593 = v591 | v592;
                    let v594 = bitcast<f32>(v593);
                    p17 = v594;
                    break;
                  }
                  let v595 = (v588 == 0u);
                  if v595 {
                    let v596 = (v589 == 0u);
                    if v596 {
                      let v597 = bitcast<f32>(v586);
                      p17 = v597;
                      break;
                    }
                    let v598 = f32(v589);
                    let v599 = v598 * 5.9604645E-8f;
                    let v600 = bitcast<u32>(v599);
                    let v601 = v600 | v586;
                    let v602 = bitcast<f32>(v601);
                    p17 = v602;
                    break;
                  }
                  let v603 = v588 + 112u;
                  let v604 = v603 << 23u;
                  let v605 = v586 | v604;
                  let v606 = v589 << 13u;
                  let v607 = v605 | v606;
                  let v608 = bitcast<f32>(v607);
                  p17 = v608;
                  break;
                }
                loop {
                  let v609 = (v464 == 1u);
                  if v609 {
                    let v610 = p16 + p17;
                    p23 = v610;
                    break;
                  }
                  let v611 = (v464 == 2u);
                  if v611 {
                    let v612 = p16 * p17;
                    p23 = v612;
                    break;
                  }
                  let v613 = bitcast<u32>(p16);
                  let v614 = v613 & 2139095040u;
                  let v615 = (v614 == 2139095040u);
                  if v615 {
                    let v616 = v613 & 8388607u;
                    let v617 = (v616 != 0u);
                    p18 = v617;
                  } else {
                    p18 = v615;
                  }
                  if p18 {
                    p20 = p18;
                  } else {
                    let v618 = bitcast<u32>(p17);
                    let v619 = v618 & 2139095040u;
                    let v620 = (v619 == 2139095040u);
                    if v620 {
                      let v621 = v618 & 8388607u;
                      let v622 = (v621 != 0u);
                      p19 = v622;
                    } else {
                      p19 = v620;
                    }
                    p20 = p19;
                  }
                  if p20 {
                    p23 = bitcast<f32>(const_bits_7fc00000);
                    break;
                  }
                  let v623 = (v464 == 3u);
                  if v623 {
                    let v624 = (p17 < p16);
                    if v624 {
                      p22 = p17;
                    } else {
                      p22 = p16;
                    }
                    p23 = p22;
                    break;
                  }
                  let v625 = (p17 > p16);
                  if v625 {
                    p21 = p17;
                  } else {
                    p21 = p16;
                  }
                  p23 = p21;
                  break;
                }
                loop {
                  let v626 = bitcast<u32>(p23);
                  let v627 = v626 >> 16u;
                  let v628 = v627 & 32768u;
                  let v629 = v626 & 2147483647u;
                  let v630 = (v629 > 2139095040u);
                  if v630 {
                    let v631 = v628 | 32256u;
                    p30 = v631;
                    break;
                  }
                  let v632 = (v629 >= 1199566848u);
                  if v632 {
                    let v633 = v628 | 31744u;
                    p30 = v633;
                    break;
                  }
                  let v634 = (v629 < 855638017u);
                  if v634 {
                    p30 = v628;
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
                      p28 = v648;
                    } else {
                      let v649 = (v644 == v647);
                      if v649 {
                        let v650 = v641 & 1u;
                        let v651 = (v650 != 0u);
                        p27 = v651;
                      } else {
                        p27 = v649;
                      }
                      p28 = p27;
                    }
                    if p28 {
                      let v652 = v641 + 1u;
                      p29 = v652;
                    } else {
                      p29 = v641;
                    }
                    let v653 = v628 | p29;
                    p30 = v653;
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
                    p25 = v660;
                  } else {
                    let v661 = (v659 == 4096u);
                    if v661 {
                      let v662 = v658 & 1u;
                      let v663 = (v662 != 0u);
                      p24 = v663;
                    } else {
                      p24 = v661;
                    }
                    p25 = p24;
                  }
                  if p25 {
                    let v664 = v658 + 1u;
                    p26 = v664;
                  } else {
                    p26 = v658;
                  }
                  let v665 = v628 | p26;
                  p30 = v665;
                  break;
                }
                p31 = p30;
              } else {
                p31 = v549;
              }
              let v666 = 65535u << v557;
              let v667 = ~v666;
              let v668 = v555 & v667;
              let v669 = p31 << v557;
              let v670 = v669 & v666;
              let v671 = v668 | v670;
              var v672: u32;
              loop {
                let v673 = atomicCompareExchangeWeak(&NO[(v554 * 4u) >> 2u], v555, v671);
                if v673.exchanged || v673.old_value != v555 {
                  v672 = v673.old_value;
                  break;
                }
              }
              let v674 = v672;
              let v675 = (v674 == v555);
              if v675 {
                break;
              }
              continuing {
                let v676 = p15 + 1u;
                p15 = v676;
              }
            }
            break;
          }
          let v677 = v472 * 4u;
          let v678 = v677 >> 2u;
          let v679 = NU[(v678 * 4u) >> 2u];
          let v680 = (v464 == 0u);
          if v680 {
            let v681 = v467 * 4u;
            let v682 = v681 >> 2u;
            atomicStore(&NO[(v682 * 4u) >> 2u], v679);
            break;
          }
          let v683 = v467 * 4u;
          let v684 = v683 >> 2u;
          let v685 = atomicLoad(&NO[(v684 * 4u) >> 2u]);
          let v686 = (v463 == 0u);
          if v686 {
            let v687 = bitcast<f32>(v685);
            let v688 = bitcast<f32>(v679);
            loop {
              let v689 = (v464 == 1u);
              if v689 {
                let v690 = v687 + v688;
                p14 = v690;
                break;
              }
              let v691 = (v464 == 2u);
              if v691 {
                let v692 = v687 * v688;
                p14 = v692;
                break;
              }
              let v693 = v685 & 2139095040u;
              let v694 = (v693 == 2139095040u);
              if v694 {
                let v695 = v685 & 8388607u;
                let v696 = (v695 != 0u);
                p9 = v696;
              } else {
                p9 = v694;
              }
              if p9 {
                p11 = p9;
              } else {
                let v697 = v679 & 2139095040u;
                let v698 = (v697 == 2139095040u);
                if v698 {
                  let v699 = v679 & 8388607u;
                  let v700 = (v699 != 0u);
                  p10 = v700;
                } else {
                  p10 = v698;
                }
                p11 = p10;
              }
              if p11 {
                p14 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v701 = (v464 == 3u);
              if v701 {
                let v702 = (v688 < v687);
                if v702 {
                  p13 = v688;
                } else {
                  p13 = v687;
                }
                p14 = p13;
                break;
              }
              let v703 = (v688 > v687);
              if v703 {
                p12 = v688;
              } else {
                p12 = v687;
              }
              p14 = p12;
              break;
            }
            let v704 = bitcast<u32>(p14);
            atomicStore(&NO[(v684 * 4u) >> 2u], v704);
          } else {
            let v705 = i32(v685);
            let v706 = i32(v679);
            loop {
              let v707 = (v464 == 1u);
              if v707 {
                let v708 = v705 + v706;
                p8 = v708;
                break;
              }
              let v709 = (v464 == 2u);
              if v709 {
                let v710 = v705 * v706;
                p8 = v710;
                break;
              }
              let v711 = (v464 == 3u);
              if v711 {
                let v712 = (v706 < v705);
                if v712 {
                  p7 = v706;
                } else {
                  p7 = v705;
                }
                p8 = p7;
                break;
              }
              let v713 = (v706 > v705);
              if v713 {
                p6 = v706;
              } else {
                p6 = v705;
              }
              p8 = p6;
              break;
            }
            let v714 = u32(p8);
            atomicStore(&NO[(v684 * 4u) >> 2u], v714);
          }
          break;
        }
        break;
      }
      continuing {
        let v715 = p2 + 1u;
        p2 = v715;
      }
    }
    break;
  }
  return;
}
