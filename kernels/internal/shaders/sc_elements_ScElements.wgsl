var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
@group(0) @binding(4) var<uniform> sp: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> SO: array<atomic<u32>>;
@group(0) @binding(1) var<storage, read_write> SI: array<u32>;
@group(0) @binding(2) var<storage, read_write> SU: array<u32>;
@group(0) @binding(3) var<storage, read_write> SS: array<atomic<u32>>;

@compute @workgroup_size(256, 1, 1)
fn ScElements(@builtin(workgroup_id) a_ScElements_gid: vec3<u32>, @builtin(local_invocation_id) a_ScElements_tid: vec3<u32>) {
  var p1: bool;
  var p2: u32;
  var p3: u32;
  var p4: u32;
  var p5: i32;
  var p6: u32;
  var p7: u32;
  var p8: bool;
  var p9: i32;
  var p10: bool;
  var p11: u32;
  var p12: u32;
  var p13: bool;
  var p14: i32;
  var p15: i32;
  var p16: i32;
  var p17: bool;
  var p18: bool;
  var p19: bool;
  var p20: f32;
  var p21: f32;
  var p22: f32;
  var p23: u32;
  var p24: f32;
  var p25: f32;
  var p26: bool;
  var p27: bool;
  var p28: bool;
  var p29: f32;
  var p30: f32;
  var p31: f32;
  var p32: bool;
  var p33: bool;
  var p34: u32;
  var p35: bool;
  var p36: bool;
  var p37: u32;
  var p38: u32;
  var p39: u32;
  var p40: bool;
  var p41: bool;
  var p42: bool;
  var p43: u32;
  var p44: u32;
  var p45: bool;
  var p46: bool;
  var p47: bool;
  var p48: u32;
  var p49: u32;
  var p50: u32;
  var p51: u32;
  var p52: u32;
  var p53: u32;
  var p54: bool;
  var p55: i32;
  var p56: bool;
  var p57: u32;
  var p58: u32;
  var p59: bool;
  var p60: i32;
  var p61: i32;
  var p62: i32;
  var p63: bool;
  var p64: bool;
  var p65: bool;
  var p66: f32;
  var p67: f32;
  var p68: f32;
  var p69: u32;
  var p70: f32;
  var p71: f32;
  var p72: bool;
  var p73: bool;
  var p74: bool;
  var p75: f32;
  var p76: f32;
  var p77: f32;
  var p78: bool;
  var p79: bool;
  var p80: u32;
  var p81: bool;
  var p82: bool;
  var p83: u32;
  var p84: u32;
  var p85: u32;
  var p86: bool;
  var p87: bool;
  var p88: bool;
  var p89: u32;
  var p90: u32;
  var p91: bool;
  var p92: bool;
  var p93: bool;
  var p94: u32;
  var p95: u32;
  var p96: u32;
  var p97: u32;
  var p98: u32;
  var p99: bool;
  var p100: bool;
  var p101: u32;
  var p102: u32;
  var p103: u32;
  var p104: u32;
  var p105: u32;
  var v261: u32;
  var v550: u32;
  let v105 = a_ScElements_gid;
  let v106 = a_ScElements_tid;
  loop {
    let v107 = sp[2][0];
    let v108 = v105[1];
    let v109 = v108 * v107;
    let v110 = v105[0];
    let v111 = v109 + v110;
    let v112 = v111 * 256u;
    let v113 = v106[0];
    let v114 = v112 + v113;
    let v115 = (v114 == 0u);
    if v115 {
      let v116 = sp[2][1];
      let v117 = (v116 != 0u);
      p1 = v117;
    } else {
      p1 = v115;
    }
    if p1 {
      let v118 = sp[2][1];
      atomicStore(&SS[1], v118);
    }
    let v119 = sp[0][1];
    let v120 = (v114 >= v119);
    if v120 {
      break;
    }
    p2 = v114;
    p3 = 0u;
    p4 = 0u;
    p5 = 5i;
    loop {
      let v121 = (p5 >= 0i);
      if !(v121) {
        break;
      }
      let v122 = u32(p5);
      let v123 = sp[2][2];
      let v124 = (v122 < v123);
      if v124 {
        let v125 = sp[0][0];
        let v126 = (v125 == 1u);
        if v126 {
          p99 = v126;
        } else {
          let v127 = sp[2][3];
          let v128 = (v122 != v127);
          p99 = v128;
        }
        p100 = p99;
      } else {
        p100 = v124;
      }
      if p100 {
        let v129 = sp[((u32(p5)) * 4u + 52u) >> 4u][(((u32(p5)) * 4u + 52u) >> 2u) & 3u];
        let v130 = p2 % v129;
        let v131 = p2 / v129;
        let v132 = sp[2][3];
        let v133 = (v122 != v132);
        if v133 {
          let v134 = sp[((u32(p5)) * 4u + 76u) >> 4u][(((u32(p5)) * 4u + 76u) >> 2u) & 3u];
          let v135 = v130 * v134;
          let v136 = p3 + v135;
          let v137 = sp[((u32(p5)) * 4u + 100u) >> 4u][(((u32(p5)) * 4u + 100u) >> 2u) & 3u];
          let v138 = v130 * v137;
          let v139 = p4 + v138;
          p101 = v136;
          p102 = v139;
        } else {
          p101 = p3;
          p102 = p4;
        }
        p103 = v131;
        p104 = p101;
        p105 = p102;
      } else {
        p103 = p2;
        p104 = p3;
        p105 = p4;
      }
      continuing {
        let v140 = p5 - 1i;
        p2 = p103;
        p3 = p104;
        p4 = p105;
        p5 = v140;
      }
    }
    let v141 = sp[0][0];
    let v142 = (v141 == 1u);
    if v142 {
      loop {
        let v143 = sp[1][0];
        let v144 = sp[1][1];
        let v145 = v144 + v114;
        loop {
          let v146 = (v143 == 8u);
          if v146 {
            let v147 = v145 * 8u;
            let v148 = v147 >> 2u;
            let v149 = SI[(v148 * 4u) >> 2u];
            let v150 = v147 + 4u;
            let v151 = v150 >> 2u;
            let v152 = SI[(v151 * 4u) >> 2u];
            let v153 = i32(v149);
            let v154 = v149 & 2147483648u;
            let v155 = (v154 != 0u);
            if v155 {
              p53 = 4294967295u;
            } else {
              p53 = 0u;
            }
            let v156 = (v152 == p53);
            p54 = v156;
            p55 = v153;
            break;
          }
          let v157 = v145 * 4u;
          let v158 = v157 >> 2u;
          let v159 = SI[(v158 * 4u) >> 2u];
          let v160 = i32(v159);
          p54 = true;
          p55 = v160;
          break;
        }
        let v161 = !p54;
        if v161 {
          p58 = u32();
          p59 = v161;
        } else {
          let v162 = sp[3][0];
          loop {
            let v163 = i32(v162);
            let v164 = (p55 < 0i);
            if v164 {
              let v165 = -v163;
              let v166 = (p55 < v165);
              if v166 {
                p56 = false;
                p57 = 0u;
                break;
              }
              let v167 = p55 + v163;
              let v168 = u32(v167);
              p56 = true;
              p57 = v168;
              break;
            }
            let v169 = (p55 >= v163);
            if v169 {
              p56 = false;
              p57 = 0u;
              break;
            }
            let v170 = u32(p55);
            p56 = true;
            p57 = v170;
            break;
          }
          let v171 = !p56;
          p58 = p57;
          p59 = v171;
        }
        if p59 {
          let v172 = sp[2][1];
          let v173 = (v172 != 0u);
          if v173 {
            let v174 = atomicMin(&SS[0], v114);
          }
          break;
        }
        let v175 = sp[0][2];
        let v176 = sp[0][3];
        let v177 = sp[1][3];
        let v178 = v177 + p3;
        let v179 = sp[2][3];
        let v180 = sp[(v179 * 4u + 76u) >> 4u][((v179 * 4u + 76u) >> 2u) & 3u];
        let v181 = p58 * v180;
        let v182 = v178 + v181;
        let v183 = sp[1][2];
        let v184 = v183 + v114;
        loop {
          let v185 = (v175 == 5u);
          if v185 {
            let v186 = v184 * 8u;
            let v187 = v186 >> 2u;
            let v188 = SU[(v187 * 4u) >> 2u];
            let v189 = v186 + 4u;
            let v190 = v189 >> 2u;
            let v191 = SU[(v190 * 4u) >> 2u];
            let v192 = (v176 == 0u);
            if v192 {
              let v193 = v182 * 8u;
              let v194 = v193 >> 2u;
              atomicStore(&SO[(v194 * 4u) >> 2u], v188);
              let v195 = v193 + 4u;
              let v196 = v195 >> 2u;
              atomicStore(&SO[(v196 * 4u) >> 2u], v191);
              break;
            }
            let v197 = v182 * 8u;
            let v198 = v197 >> 2u;
            let v199 = atomicLoad(&SO[(v198 * 4u) >> 2u]);
            let v200 = v197 + 4u;
            let v201 = v200 >> 2u;
            let v202 = atomicLoad(&SO[(v201 * 4u) >> 2u]);
            loop {
              let v203 = (v176 == 1u);
              if v203 {
                let v204 = v199 + v188;
                let v205 = v202 + v191;
                let v206 = (v204 < v199);
                if v206 {
                  p96 = 1u;
                } else {
                  p96 = 0u;
                }
                let v207 = v205 + p96;
                p97 = v204;
                p98 = v207;
                break;
              }
              let v208 = (v176 == 2u);
              if v208 {
                let v209 = v199 & 65535u;
                let v210 = v199 >> 16u;
                let v211 = v188 & 65535u;
                let v212 = v188 >> 16u;
                let v213 = v209 * v211;
                let v214 = v209 * v212;
                let v215 = v210 * v211;
                let v216 = v210 * v212;
                let v217 = v213 >> 16u;
                let v218 = v214 & 65535u;
                let v219 = v217 + v218;
                let v220 = v215 & 65535u;
                let v221 = v219 + v220;
                let v222 = v213 & 65535u;
                let v223 = v221 << 16u;
                let v224 = v222 | v223;
                let v225 = v214 >> 16u;
                let v226 = v216 + v225;
                let v227 = v215 >> 16u;
                let v228 = v226 + v227;
                let v229 = v221 >> 16u;
                let v230 = v228 + v229;
                let v231 = v199 * v191;
                let v232 = v202 * v188;
                let v233 = v231 + v232;
                let v234 = v230 + v233;
                p97 = v224;
                p98 = v234;
                break;
              }
              let v235 = (v176 == 3u);
              if v235 {
                loop {
                  let v236 = v191 & 2147483648u;
                  let v237 = (v236 != 0u);
                  let v238 = v202 & 2147483648u;
                  let v239 = (v238 != 0u);
                  let v240 = (v237 != v239);
                  if v240 {
                    p93 = v237;
                    break;
                  }
                  let v241 = (v191 < v202);
                  if v241 {
                    p92 = v241;
                  } else {
                    let v242 = (v191 == v202);
                    if v242 {
                      let v243 = (v188 < v199);
                      p91 = v243;
                    } else {
                      p91 = v242;
                    }
                    p92 = p91;
                  }
                  p93 = p92;
                  break;
                }
                if p93 {
                  p94 = v188;
                  p95 = v191;
                } else {
                  p94 = v199;
                  p95 = v202;
                }
                p97 = p94;
                p98 = p95;
                break;
              }
              loop {
                let v244 = v202 & 2147483648u;
                let v245 = (v244 != 0u);
                let v246 = v191 & 2147483648u;
                let v247 = (v246 != 0u);
                let v248 = (v245 != v247);
                if v248 {
                  p88 = v245;
                  break;
                }
                let v249 = (v202 < v191);
                if v249 {
                  p87 = v249;
                } else {
                  let v250 = (v202 == v191);
                  if v250 {
                    let v251 = (v199 < v188);
                    p86 = v251;
                  } else {
                    p86 = v250;
                  }
                  p87 = p86;
                }
                p88 = p87;
                break;
              }
              if p88 {
                p89 = v188;
                p90 = v191;
              } else {
                p89 = v199;
                p90 = v202;
              }
              p97 = p89;
              p98 = p90;
              break;
            }
            atomicStore(&SO[(v198 * 4u) >> 2u], p97);
            atomicStore(&SO[(v201 * 4u) >> 2u], p98);
            break;
          }
          let v252 = (v175 == 1u);
          if v252 {
            loop {
              let v253 = v184 >> 1u;
              let v254 = v253 * 4u;
              let v255 = v254 >> 2u;
              let v256 = SU[(v255 * 4u) >> 2u];
              let v257 = v184 & 1u;
              let v258 = v257 * 16u;
              let v259 = v258 & 31u;
              let v260 = v256 >> v259;
              v261 = v260 & 65535u;
              break;
            }
            let v262 = v182 & 1u;
            let v263 = v182 >> 1u;
            let v264 = v263 * 4u;
            p69 = 0u;
            loop {
              let v265 = (p69 < 1000000u);
              if !(v265) {
                break;
              }
              let v266 = v264 >> 2u;
              let v267 = atomicLoad(&SO[(v266 * 4u) >> 2u]);
              let v268 = v262 * 16u;
              let v269 = v268 & 31u;
              let v270 = v267 >> v269;
              let v271 = v270 & 65535u;
              let v272 = (v176 != 0u);
              if v272 {
                loop {
                  let v273 = v271 & 32768u;
                  let v274 = v273 << 16u;
                  let v275 = v271 >> 10u;
                  let v276 = v275 & 31u;
                  let v277 = v271 & 1023u;
                  let v278 = (v276 == 31u);
                  if v278 {
                    let v279 = v274 | 2139095040u;
                    let v280 = v277 << 13u;
                    let v281 = v279 | v280;
                    let v282 = bitcast<f32>(v281);
                    p70 = v282;
                    break;
                  }
                  let v283 = (v276 == 0u);
                  if v283 {
                    let v284 = (v277 == 0u);
                    if v284 {
                      let v285 = bitcast<f32>(v274);
                      p70 = v285;
                      break;
                    }
                    let v286 = f32(v277);
                    let v287 = v286 * 5.9604645E-8f;
                    let v288 = bitcast<u32>(v287);
                    let v289 = v288 | v274;
                    let v290 = bitcast<f32>(v289);
                    p70 = v290;
                    break;
                  }
                  let v291 = v276 + 112u;
                  let v292 = v291 << 23u;
                  let v293 = v274 | v292;
                  let v294 = v277 << 13u;
                  let v295 = v293 | v294;
                  let v296 = bitcast<f32>(v295);
                  p70 = v296;
                  break;
                }
                loop {
                  let v297 = v261 & 32768u;
                  let v298 = v297 << 16u;
                  let v299 = v261 >> 10u;
                  let v300 = v299 & 31u;
                  let v301 = v261 & 1023u;
                  let v302 = (v300 == 31u);
                  if v302 {
                    let v303 = v298 | 2139095040u;
                    let v304 = v301 << 13u;
                    let v305 = v303 | v304;
                    let v306 = bitcast<f32>(v305);
                    p71 = v306;
                    break;
                  }
                  let v307 = (v300 == 0u);
                  if v307 {
                    let v308 = (v301 == 0u);
                    if v308 {
                      let v309 = bitcast<f32>(v298);
                      p71 = v309;
                      break;
                    }
                    let v310 = f32(v301);
                    let v311 = v310 * 5.9604645E-8f;
                    let v312 = bitcast<u32>(v311);
                    let v313 = v312 | v298;
                    let v314 = bitcast<f32>(v313);
                    p71 = v314;
                    break;
                  }
                  let v315 = v300 + 112u;
                  let v316 = v315 << 23u;
                  let v317 = v298 | v316;
                  let v318 = v301 << 13u;
                  let v319 = v317 | v318;
                  let v320 = bitcast<f32>(v319);
                  p71 = v320;
                  break;
                }
                loop {
                  let v321 = (v176 == 1u);
                  if v321 {
                    let v322 = p70 + p71;
                    p77 = v322;
                    break;
                  }
                  let v323 = (v176 == 2u);
                  if v323 {
                    let v324 = p70 * p71;
                    p77 = v324;
                    break;
                  }
                  let v325 = bitcast<u32>(p70);
                  let v326 = v325 & 2139095040u;
                  let v327 = (v326 == 2139095040u);
                  if v327 {
                    let v328 = v325 & 8388607u;
                    let v329 = (v328 != 0u);
                    p72 = v329;
                  } else {
                    p72 = v327;
                  }
                  if p72 {
                    p74 = p72;
                  } else {
                    let v330 = bitcast<u32>(p71);
                    let v331 = v330 & 2139095040u;
                    let v332 = (v331 == 2139095040u);
                    if v332 {
                      let v333 = v330 & 8388607u;
                      let v334 = (v333 != 0u);
                      p73 = v334;
                    } else {
                      p73 = v332;
                    }
                    p74 = p73;
                  }
                  if p74 {
                    p77 = bitcast<f32>(const_bits_7fc00000);
                    break;
                  }
                  let v335 = (v176 == 3u);
                  if v335 {
                    let v336 = (p71 < p70);
                    if v336 {
                      p76 = p71;
                    } else {
                      p76 = p70;
                    }
                    p77 = p76;
                    break;
                  }
                  let v337 = (p71 > p70);
                  if v337 {
                    p75 = p71;
                  } else {
                    p75 = p70;
                  }
                  p77 = p75;
                  break;
                }
                loop {
                  let v338 = bitcast<u32>(p77);
                  let v339 = v338 >> 16u;
                  let v340 = v339 & 32768u;
                  let v341 = v338 & 2147483647u;
                  let v342 = (v341 > 2139095040u);
                  if v342 {
                    let v343 = v340 | 32256u;
                    p84 = v343;
                    break;
                  }
                  let v344 = (v341 >= 1199566848u);
                  if v344 {
                    let v345 = v340 | 31744u;
                    p84 = v345;
                    break;
                  }
                  let v346 = (v341 < 855638017u);
                  if v346 {
                    p84 = v340;
                    break;
                  }
                  let v347 = v341 >> 23u;
                  let v348 = (v347 < 113u);
                  if v348 {
                    let v349 = v341 & 8388607u;
                    let v350 = v349 | 8388608u;
                    let v351 = 126u - v347;
                    let v352 = v351 & 31u;
                    let v353 = v350 >> v352;
                    let v354 = 1u << v352;
                    let v355 = v354 - 1u;
                    let v356 = v350 & v355;
                    let v357 = v351 - 1u;
                    let v358 = v357 & 31u;
                    let v359 = 1u << v358;
                    let v360 = (v356 > v359);
                    if v360 {
                      p82 = v360;
                    } else {
                      let v361 = (v356 == v359);
                      if v361 {
                        let v362 = v353 & 1u;
                        let v363 = (v362 != 0u);
                        p81 = v363;
                      } else {
                        p81 = v361;
                      }
                      p82 = p81;
                    }
                    if p82 {
                      let v364 = v353 + 1u;
                      p83 = v364;
                    } else {
                      p83 = v353;
                    }
                    let v365 = v340 | p83;
                    p84 = v365;
                    break;
                  }
                  let v366 = v341 & 8388607u;
                  let v367 = v347 - 112u;
                  let v368 = v367 << 10u;
                  let v369 = v366 >> 13u;
                  let v370 = v368 | v369;
                  let v371 = v366 & 8191u;
                  let v372 = (v371 > 4096u);
                  if v372 {
                    p79 = v372;
                  } else {
                    let v373 = (v371 == 4096u);
                    if v373 {
                      let v374 = v370 & 1u;
                      let v375 = (v374 != 0u);
                      p78 = v375;
                    } else {
                      p78 = v373;
                    }
                    p79 = p78;
                  }
                  if p79 {
                    let v376 = v370 + 1u;
                    p80 = v376;
                  } else {
                    p80 = v370;
                  }
                  let v377 = v340 | p80;
                  p84 = v377;
                  break;
                }
                p85 = p84;
              } else {
                p85 = v261;
              }
              let v378 = 65535u << v269;
              let v379 = ~v378;
              let v380 = v267 & v379;
              let v381 = p85 << v269;
              let v382 = v381 & v378;
              let v383 = v380 | v382;
              var v384: u32;
              loop {
                let v385 = atomicCompareExchangeWeak(&SO[(v266 * 4u) >> 2u], v267, v383);
                if v385.exchanged || v385.old_value != v267 {
                  v384 = v385.old_value;
                  break;
                }
              }
              let v386 = v384;
              let v387 = (v386 == v267);
              if v387 {
                break;
              }
              continuing {
                let v388 = p69 + 1u;
                p69 = v388;
              }
            }
            break;
          }
          let v389 = v184 * 4u;
          let v390 = v389 >> 2u;
          let v391 = SU[(v390 * 4u) >> 2u];
          let v392 = (v176 == 0u);
          if v392 {
            let v393 = v182 * 4u;
            let v394 = v393 >> 2u;
            atomicStore(&SO[(v394 * 4u) >> 2u], v391);
            break;
          }
          let v395 = v182 * 4u;
          let v396 = v395 >> 2u;
          let v397 = atomicLoad(&SO[(v396 * 4u) >> 2u]);
          let v398 = (v175 == 0u);
          if v398 {
            let v399 = bitcast<f32>(v397);
            let v400 = bitcast<f32>(v391);
            loop {
              let v401 = (v176 == 1u);
              if v401 {
                let v402 = v399 + v400;
                p68 = v402;
                break;
              }
              let v403 = (v176 == 2u);
              if v403 {
                let v404 = v399 * v400;
                p68 = v404;
                break;
              }
              let v405 = v397 & 2139095040u;
              let v406 = (v405 == 2139095040u);
              if v406 {
                let v407 = v397 & 8388607u;
                let v408 = (v407 != 0u);
                p63 = v408;
              } else {
                p63 = v406;
              }
              if p63 {
                p65 = p63;
              } else {
                let v409 = v391 & 2139095040u;
                let v410 = (v409 == 2139095040u);
                if v410 {
                  let v411 = v391 & 8388607u;
                  let v412 = (v411 != 0u);
                  p64 = v412;
                } else {
                  p64 = v410;
                }
                p65 = p64;
              }
              if p65 {
                p68 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v413 = (v176 == 3u);
              if v413 {
                let v414 = (v400 < v399);
                if v414 {
                  p67 = v400;
                } else {
                  p67 = v399;
                }
                p68 = p67;
                break;
              }
              let v415 = (v400 > v399);
              if v415 {
                p66 = v400;
              } else {
                p66 = v399;
              }
              p68 = p66;
              break;
            }
            let v416 = bitcast<u32>(p68);
            atomicStore(&SO[(v396 * 4u) >> 2u], v416);
          } else {
            let v417 = i32(v397);
            let v418 = i32(v391);
            loop {
              let v419 = (v176 == 1u);
              if v419 {
                let v420 = v417 + v418;
                p62 = v420;
                break;
              }
              let v421 = (v176 == 2u);
              if v421 {
                let v422 = v417 * v418;
                p62 = v422;
                break;
              }
              let v423 = (v176 == 3u);
              if v423 {
                let v424 = (v418 < v417);
                if v424 {
                  p61 = v418;
                } else {
                  p61 = v417;
                }
                p62 = p61;
                break;
              }
              let v425 = (v418 > v417);
              if v425 {
                p60 = v418;
              } else {
                p60 = v417;
              }
              p62 = p60;
              break;
            }
            let v426 = u32(p62);
            atomicStore(&SO[(v396 * 4u) >> 2u], v426);
          }
          break;
        }
        break;
      }
      break;
    }
    let v427 = sp[2][3];
    let v428 = sp[(v427 * 4u + 52u) >> 4u][((v427 * 4u + 52u) >> 2u) & 3u];
    let v429 = sp[(v427 * 4u + 100u) >> 4u][((v427 * 4u + 100u) >> 2u) & 3u];
    p6 = 0u;
    loop {
      let v430 = (p6 < v428);
      if !(v430) {
        break;
      }
      let v431 = p6 * v429;
      let v432 = p4 + v431;
      loop {
        let v433 = sp[1][0];
        let v434 = sp[1][1];
        let v435 = v434 + v432;
        loop {
          let v436 = (v433 == 8u);
          if v436 {
            let v437 = v435 * 8u;
            let v438 = v437 >> 2u;
            let v439 = SI[(v438 * 4u) >> 2u];
            let v440 = v437 + 4u;
            let v441 = v440 >> 2u;
            let v442 = SI[(v441 * 4u) >> 2u];
            let v443 = i32(v439);
            let v444 = v439 & 2147483648u;
            let v445 = (v444 != 0u);
            if v445 {
              p7 = 4294967295u;
            } else {
              p7 = 0u;
            }
            let v446 = (v442 == p7);
            p8 = v446;
            p9 = v443;
            break;
          }
          let v447 = v435 * 4u;
          let v448 = v447 >> 2u;
          let v449 = SI[(v448 * 4u) >> 2u];
          let v450 = i32(v449);
          p8 = true;
          p9 = v450;
          break;
        }
        let v451 = !p8;
        if v451 {
          p12 = u32();
          p13 = v451;
        } else {
          let v452 = sp[3][0];
          loop {
            let v453 = i32(v452);
            let v454 = (p9 < 0i);
            if v454 {
              let v455 = -v453;
              let v456 = (p9 < v455);
              if v456 {
                p10 = false;
                p11 = 0u;
                break;
              }
              let v457 = p9 + v453;
              let v458 = u32(v457);
              p10 = true;
              p11 = v458;
              break;
            }
            let v459 = (p9 >= v453);
            if v459 {
              p10 = false;
              p11 = 0u;
              break;
            }
            let v460 = u32(p9);
            p10 = true;
            p11 = v460;
            break;
          }
          let v461 = !p10;
          p12 = p11;
          p13 = v461;
        }
        if p13 {
          let v462 = sp[2][1];
          let v463 = (v462 != 0u);
          if v463 {
            let v464 = atomicMin(&SS[0], v432);
          }
          break;
        }
        let v465 = sp[0][2];
        let v466 = sp[0][3];
        let v467 = sp[1][3];
        let v468 = v467 + p3;
        let v469 = sp[(v427 * 4u + 76u) >> 4u][((v427 * 4u + 76u) >> 2u) & 3u];
        let v470 = p12 * v469;
        let v471 = v468 + v470;
        let v472 = sp[1][2];
        let v473 = v472 + v432;
        loop {
          let v474 = (v465 == 5u);
          if v474 {
            let v475 = v473 * 8u;
            let v476 = v475 >> 2u;
            let v477 = SU[(v476 * 4u) >> 2u];
            let v478 = v475 + 4u;
            let v479 = v478 >> 2u;
            let v480 = SU[(v479 * 4u) >> 2u];
            let v481 = (v466 == 0u);
            if v481 {
              let v482 = v471 * 8u;
              let v483 = v482 >> 2u;
              atomicStore(&SO[(v483 * 4u) >> 2u], v477);
              let v484 = v482 + 4u;
              let v485 = v484 >> 2u;
              atomicStore(&SO[(v485 * 4u) >> 2u], v480);
              break;
            }
            let v486 = v471 * 8u;
            let v487 = v486 >> 2u;
            let v488 = atomicLoad(&SO[(v487 * 4u) >> 2u]);
            let v489 = v486 + 4u;
            let v490 = v489 >> 2u;
            let v491 = atomicLoad(&SO[(v490 * 4u) >> 2u]);
            loop {
              let v492 = (v466 == 1u);
              if v492 {
                let v493 = v488 + v477;
                let v494 = v491 + v480;
                let v495 = (v493 < v488);
                if v495 {
                  p50 = 1u;
                } else {
                  p50 = 0u;
                }
                let v496 = v494 + p50;
                p51 = v493;
                p52 = v496;
                break;
              }
              let v497 = (v466 == 2u);
              if v497 {
                let v498 = v488 & 65535u;
                let v499 = v488 >> 16u;
                let v500 = v477 & 65535u;
                let v501 = v477 >> 16u;
                let v502 = v498 * v500;
                let v503 = v498 * v501;
                let v504 = v499 * v500;
                let v505 = v499 * v501;
                let v506 = v502 >> 16u;
                let v507 = v503 & 65535u;
                let v508 = v506 + v507;
                let v509 = v504 & 65535u;
                let v510 = v508 + v509;
                let v511 = v502 & 65535u;
                let v512 = v510 << 16u;
                let v513 = v511 | v512;
                let v514 = v503 >> 16u;
                let v515 = v505 + v514;
                let v516 = v504 >> 16u;
                let v517 = v515 + v516;
                let v518 = v510 >> 16u;
                let v519 = v517 + v518;
                let v520 = v488 * v480;
                let v521 = v491 * v477;
                let v522 = v520 + v521;
                let v523 = v519 + v522;
                p51 = v513;
                p52 = v523;
                break;
              }
              let v524 = (v466 == 3u);
              if v524 {
                loop {
                  let v525 = v480 & 2147483648u;
                  let v526 = (v525 != 0u);
                  let v527 = v491 & 2147483648u;
                  let v528 = (v527 != 0u);
                  let v529 = (v526 != v528);
                  if v529 {
                    p47 = v526;
                    break;
                  }
                  let v530 = (v480 < v491);
                  if v530 {
                    p46 = v530;
                  } else {
                    let v531 = (v480 == v491);
                    if v531 {
                      let v532 = (v477 < v488);
                      p45 = v532;
                    } else {
                      p45 = v531;
                    }
                    p46 = p45;
                  }
                  p47 = p46;
                  break;
                }
                if p47 {
                  p48 = v477;
                  p49 = v480;
                } else {
                  p48 = v488;
                  p49 = v491;
                }
                p51 = p48;
                p52 = p49;
                break;
              }
              loop {
                let v533 = v491 & 2147483648u;
                let v534 = (v533 != 0u);
                let v535 = v480 & 2147483648u;
                let v536 = (v535 != 0u);
                let v537 = (v534 != v536);
                if v537 {
                  p42 = v534;
                  break;
                }
                let v538 = (v491 < v480);
                if v538 {
                  p41 = v538;
                } else {
                  let v539 = (v491 == v480);
                  if v539 {
                    let v540 = (v488 < v477);
                    p40 = v540;
                  } else {
                    p40 = v539;
                  }
                  p41 = p40;
                }
                p42 = p41;
                break;
              }
              if p42 {
                p43 = v477;
                p44 = v480;
              } else {
                p43 = v488;
                p44 = v491;
              }
              p51 = p43;
              p52 = p44;
              break;
            }
            atomicStore(&SO[(v487 * 4u) >> 2u], p51);
            atomicStore(&SO[(v490 * 4u) >> 2u], p52);
            break;
          }
          let v541 = (v465 == 1u);
          if v541 {
            loop {
              let v542 = v473 >> 1u;
              let v543 = v542 * 4u;
              let v544 = v543 >> 2u;
              let v545 = SU[(v544 * 4u) >> 2u];
              let v546 = v473 & 1u;
              let v547 = v546 * 16u;
              let v548 = v547 & 31u;
              let v549 = v545 >> v548;
              v550 = v549 & 65535u;
              break;
            }
            let v551 = v471 & 1u;
            let v552 = v471 >> 1u;
            let v553 = v552 * 4u;
            p23 = 0u;
            loop {
              let v554 = (p23 < 1000000u);
              if !(v554) {
                break;
              }
              let v555 = v553 >> 2u;
              let v556 = atomicLoad(&SO[(v555 * 4u) >> 2u]);
              let v557 = v551 * 16u;
              let v558 = v557 & 31u;
              let v559 = v556 >> v558;
              let v560 = v559 & 65535u;
              let v561 = (v466 != 0u);
              if v561 {
                loop {
                  let v562 = v560 & 32768u;
                  let v563 = v562 << 16u;
                  let v564 = v560 >> 10u;
                  let v565 = v564 & 31u;
                  let v566 = v560 & 1023u;
                  let v567 = (v565 == 31u);
                  if v567 {
                    let v568 = v563 | 2139095040u;
                    let v569 = v566 << 13u;
                    let v570 = v568 | v569;
                    let v571 = bitcast<f32>(v570);
                    p24 = v571;
                    break;
                  }
                  let v572 = (v565 == 0u);
                  if v572 {
                    let v573 = (v566 == 0u);
                    if v573 {
                      let v574 = bitcast<f32>(v563);
                      p24 = v574;
                      break;
                    }
                    let v575 = f32(v566);
                    let v576 = v575 * 5.9604645E-8f;
                    let v577 = bitcast<u32>(v576);
                    let v578 = v577 | v563;
                    let v579 = bitcast<f32>(v578);
                    p24 = v579;
                    break;
                  }
                  let v580 = v565 + 112u;
                  let v581 = v580 << 23u;
                  let v582 = v563 | v581;
                  let v583 = v566 << 13u;
                  let v584 = v582 | v583;
                  let v585 = bitcast<f32>(v584);
                  p24 = v585;
                  break;
                }
                loop {
                  let v586 = v550 & 32768u;
                  let v587 = v586 << 16u;
                  let v588 = v550 >> 10u;
                  let v589 = v588 & 31u;
                  let v590 = v550 & 1023u;
                  let v591 = (v589 == 31u);
                  if v591 {
                    let v592 = v587 | 2139095040u;
                    let v593 = v590 << 13u;
                    let v594 = v592 | v593;
                    let v595 = bitcast<f32>(v594);
                    p25 = v595;
                    break;
                  }
                  let v596 = (v589 == 0u);
                  if v596 {
                    let v597 = (v590 == 0u);
                    if v597 {
                      let v598 = bitcast<f32>(v587);
                      p25 = v598;
                      break;
                    }
                    let v599 = f32(v590);
                    let v600 = v599 * 5.9604645E-8f;
                    let v601 = bitcast<u32>(v600);
                    let v602 = v601 | v587;
                    let v603 = bitcast<f32>(v602);
                    p25 = v603;
                    break;
                  }
                  let v604 = v589 + 112u;
                  let v605 = v604 << 23u;
                  let v606 = v587 | v605;
                  let v607 = v590 << 13u;
                  let v608 = v606 | v607;
                  let v609 = bitcast<f32>(v608);
                  p25 = v609;
                  break;
                }
                loop {
                  let v610 = (v466 == 1u);
                  if v610 {
                    let v611 = p24 + p25;
                    p31 = v611;
                    break;
                  }
                  let v612 = (v466 == 2u);
                  if v612 {
                    let v613 = p24 * p25;
                    p31 = v613;
                    break;
                  }
                  let v614 = bitcast<u32>(p24);
                  let v615 = v614 & 2139095040u;
                  let v616 = (v615 == 2139095040u);
                  if v616 {
                    let v617 = v614 & 8388607u;
                    let v618 = (v617 != 0u);
                    p26 = v618;
                  } else {
                    p26 = v616;
                  }
                  if p26 {
                    p28 = p26;
                  } else {
                    let v619 = bitcast<u32>(p25);
                    let v620 = v619 & 2139095040u;
                    let v621 = (v620 == 2139095040u);
                    if v621 {
                      let v622 = v619 & 8388607u;
                      let v623 = (v622 != 0u);
                      p27 = v623;
                    } else {
                      p27 = v621;
                    }
                    p28 = p27;
                  }
                  if p28 {
                    p31 = bitcast<f32>(const_bits_7fc00000);
                    break;
                  }
                  let v624 = (v466 == 3u);
                  if v624 {
                    let v625 = (p25 < p24);
                    if v625 {
                      p30 = p25;
                    } else {
                      p30 = p24;
                    }
                    p31 = p30;
                    break;
                  }
                  let v626 = (p25 > p24);
                  if v626 {
                    p29 = p25;
                  } else {
                    p29 = p24;
                  }
                  p31 = p29;
                  break;
                }
                loop {
                  let v627 = bitcast<u32>(p31);
                  let v628 = v627 >> 16u;
                  let v629 = v628 & 32768u;
                  let v630 = v627 & 2147483647u;
                  let v631 = (v630 > 2139095040u);
                  if v631 {
                    let v632 = v629 | 32256u;
                    p38 = v632;
                    break;
                  }
                  let v633 = (v630 >= 1199566848u);
                  if v633 {
                    let v634 = v629 | 31744u;
                    p38 = v634;
                    break;
                  }
                  let v635 = (v630 < 855638017u);
                  if v635 {
                    p38 = v629;
                    break;
                  }
                  let v636 = v630 >> 23u;
                  let v637 = (v636 < 113u);
                  if v637 {
                    let v638 = v630 & 8388607u;
                    let v639 = v638 | 8388608u;
                    let v640 = 126u - v636;
                    let v641 = v640 & 31u;
                    let v642 = v639 >> v641;
                    let v643 = 1u << v641;
                    let v644 = v643 - 1u;
                    let v645 = v639 & v644;
                    let v646 = v640 - 1u;
                    let v647 = v646 & 31u;
                    let v648 = 1u << v647;
                    let v649 = (v645 > v648);
                    if v649 {
                      p36 = v649;
                    } else {
                      let v650 = (v645 == v648);
                      if v650 {
                        let v651 = v642 & 1u;
                        let v652 = (v651 != 0u);
                        p35 = v652;
                      } else {
                        p35 = v650;
                      }
                      p36 = p35;
                    }
                    if p36 {
                      let v653 = v642 + 1u;
                      p37 = v653;
                    } else {
                      p37 = v642;
                    }
                    let v654 = v629 | p37;
                    p38 = v654;
                    break;
                  }
                  let v655 = v630 & 8388607u;
                  let v656 = v636 - 112u;
                  let v657 = v656 << 10u;
                  let v658 = v655 >> 13u;
                  let v659 = v657 | v658;
                  let v660 = v655 & 8191u;
                  let v661 = (v660 > 4096u);
                  if v661 {
                    p33 = v661;
                  } else {
                    let v662 = (v660 == 4096u);
                    if v662 {
                      let v663 = v659 & 1u;
                      let v664 = (v663 != 0u);
                      p32 = v664;
                    } else {
                      p32 = v662;
                    }
                    p33 = p32;
                  }
                  if p33 {
                    let v665 = v659 + 1u;
                    p34 = v665;
                  } else {
                    p34 = v659;
                  }
                  let v666 = v629 | p34;
                  p38 = v666;
                  break;
                }
                p39 = p38;
              } else {
                p39 = v550;
              }
              let v667 = 65535u << v558;
              let v668 = ~v667;
              let v669 = v556 & v668;
              let v670 = p39 << v558;
              let v671 = v670 & v667;
              let v672 = v669 | v671;
              var v673: u32;
              loop {
                let v674 = atomicCompareExchangeWeak(&SO[(v555 * 4u) >> 2u], v556, v672);
                if v674.exchanged || v674.old_value != v556 {
                  v673 = v674.old_value;
                  break;
                }
              }
              let v675 = v673;
              let v676 = (v675 == v556);
              if v676 {
                break;
              }
              continuing {
                let v677 = p23 + 1u;
                p23 = v677;
              }
            }
            break;
          }
          let v678 = v473 * 4u;
          let v679 = v678 >> 2u;
          let v680 = SU[(v679 * 4u) >> 2u];
          let v681 = (v466 == 0u);
          if v681 {
            let v682 = v471 * 4u;
            let v683 = v682 >> 2u;
            atomicStore(&SO[(v683 * 4u) >> 2u], v680);
            break;
          }
          let v684 = v471 * 4u;
          let v685 = v684 >> 2u;
          let v686 = atomicLoad(&SO[(v685 * 4u) >> 2u]);
          let v687 = (v465 == 0u);
          if v687 {
            let v688 = bitcast<f32>(v686);
            let v689 = bitcast<f32>(v680);
            loop {
              let v690 = (v466 == 1u);
              if v690 {
                let v691 = v688 + v689;
                p22 = v691;
                break;
              }
              let v692 = (v466 == 2u);
              if v692 {
                let v693 = v688 * v689;
                p22 = v693;
                break;
              }
              let v694 = v686 & 2139095040u;
              let v695 = (v694 == 2139095040u);
              if v695 {
                let v696 = v686 & 8388607u;
                let v697 = (v696 != 0u);
                p17 = v697;
              } else {
                p17 = v695;
              }
              if p17 {
                p19 = p17;
              } else {
                let v698 = v680 & 2139095040u;
                let v699 = (v698 == 2139095040u);
                if v699 {
                  let v700 = v680 & 8388607u;
                  let v701 = (v700 != 0u);
                  p18 = v701;
                } else {
                  p18 = v699;
                }
                p19 = p18;
              }
              if p19 {
                p22 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v702 = (v466 == 3u);
              if v702 {
                let v703 = (v689 < v688);
                if v703 {
                  p21 = v689;
                } else {
                  p21 = v688;
                }
                p22 = p21;
                break;
              }
              let v704 = (v689 > v688);
              if v704 {
                p20 = v689;
              } else {
                p20 = v688;
              }
              p22 = p20;
              break;
            }
            let v705 = bitcast<u32>(p22);
            atomicStore(&SO[(v685 * 4u) >> 2u], v705);
          } else {
            let v706 = i32(v686);
            let v707 = i32(v680);
            loop {
              let v708 = (v466 == 1u);
              if v708 {
                let v709 = v706 + v707;
                p16 = v709;
                break;
              }
              let v710 = (v466 == 2u);
              if v710 {
                let v711 = v706 * v707;
                p16 = v711;
                break;
              }
              let v712 = (v466 == 3u);
              if v712 {
                let v713 = (v707 < v706);
                if v713 {
                  p15 = v707;
                } else {
                  p15 = v706;
                }
                p16 = p15;
                break;
              }
              let v714 = (v707 > v706);
              if v714 {
                p14 = v707;
              } else {
                p14 = v706;
              }
              p16 = p14;
              break;
            }
            let v715 = u32(p16);
            atomicStore(&SO[(v685 * 4u) >> 2u], v715);
          }
          break;
        }
        break;
      }
      continuing {
        let v716 = p6 + 1u;
        p6 = v716;
      }
    }
    break;
  }
  return;
}
