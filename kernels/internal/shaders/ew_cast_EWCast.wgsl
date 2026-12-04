var<private> kErfInv: array<f32, 80>;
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
  var v116: bool;
  var v122: bool;
  var v249: u32;
  var v253: u32;
  var v507: u32;
  let v112 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v112;
  let v113 = a_EWCast_gid;
  let v114 = a_EWCast_tid;
  loop {
    let v115 = cpar[1][0];
    loop {
      v116 = (v115 == 1u);
      if v116 {
        p1 = v116;
      } else {
        let v117 = (v115 == 2u);
        p1 = v117;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v118 = (v115 == 6u);
      if v118 {
        p2 = v118;
      } else {
        let v119 = (v115 == 7u);
        p2 = v119;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v120 = (v115 == 5u);
      if v120 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v121 = cpar[0][3];
    loop {
      v122 = (v121 == 1u);
      if v122 {
        p4 = v122;
      } else {
        let v123 = (v121 == 2u);
        p4 = v123;
      }
      if p4 {
        break;
      }
      let v124 = (v121 == 6u);
      if v124 {
        p5 = v124;
      } else {
        let v125 = (v121 == 7u);
        p5 = v125;
      }
      if p5 {
        break;
      }
      let v126 = (v121 == 5u);
      if v126 {
        break;
      }
      break;
    }
    let v127 = (p3 == 8u);
    if v127 {
      p6 = 1u;
    } else {
      let v128 = 4u / p3;
      p6 = v128;
    }
    let v129 = cpar[1][1];
    let v130 = v113[1];
    let v131 = v130 * v129;
    let v132 = v113[0];
    let v133 = v131 + v132;
    let v134 = v133 * 256u;
    let v135 = v114[0];
    let v136 = v134 + v135;
    if v127 {
      p7 = 0u;
    } else {
      let v137 = cpar[0][2];
      let v138 = v137 / p6;
      p7 = v138;
    }
    let v139 = v136 + p7;
    if v127 {
      let v140 = cpar[0][0];
      let v141 = (v139 >= v140);
      if v141 {
        break;
      }
    }
    let v142 = (p3 != 8u);
    if v142 {
      let v143 = v139 * p6;
      let v144 = cpar[0][2];
      let v145 = cpar[0][0];
      let v146 = v144 + v145;
      let v147 = (v143 >= v146);
      p8 = v147;
    } else {
      p8 = v142;
    }
    if p8 {
      break;
    }
    let v148 = (p6 > 1u);
    if v148 {
      let v149 = v139 * 4u;
      let v150 = v149 >> 2u;
      let v151 = CD[(v150 * 4u) >> 2u];
      p9 = v151;
    } else {
      p9 = 0u;
    }
    p10 = p9;
    p11 = 0u;
    loop {
      let v152 = (p11 < p6);
      if !(v152) {
        p12 = false;
        break;
      }
      if v127 {
        let v153 = i32(v139);
        p13 = v153;
      } else {
        let v154 = v139 * p6;
        let v155 = v154 + p11;
        let v156 = i32(v155);
        let v157 = cpar[0][2];
        let v158 = i32(v157);
        let v159 = v156 - v158;
        p13 = v159;
      }
      let v160 = (p13 < 0i);
      if v160 {
        p14 = v160;
      } else {
        let v161 = cpar[0][0];
        let v162 = i32(v161);
        let v163 = (p13 >= v162);
        p14 = v163;
      }
      if p14 {
        p112 = p10;
        continue;
      }
      let v164 = cpar[0][1];
      let v165 = u32(p13);
      let v166 = v164 + v165;
      let v167 = (v121 == 0u);
      if v167 {
        p15 = v167;
      } else {
        p15 = v122;
      }
      if p15 {
        p16 = p15;
      } else {
        let v168 = (v121 == 2u);
        p16 = v168;
      }
      if p16 {
        loop {
          if v122 {
            p29 = v122;
          } else {
            let v169 = (v121 == 2u);
            p29 = v169;
          }
          if p29 {
            p31 = 2u;
            break;
          }
          let v170 = (v121 == 6u);
          if v170 {
            p30 = v170;
          } else {
            let v171 = (v121 == 7u);
            p30 = v171;
          }
          if p30 {
            p31 = 1u;
            break;
          }
          let v172 = (v121 == 5u);
          if v172 {
            p31 = 8u;
            break;
          }
          p31 = 4u;
          break;
        }
        loop {
          let v173 = (p31 == 4u);
          if v173 {
            let v174 = v166 * 4u;
            let v175 = v174 >> 2u;
            let v176 = CS[(v175 * 4u) >> 2u];
            p32 = v176;
            break;
          }
          let v177 = (p31 == 2u);
          if v177 {
            let v178 = v166 >> 1u;
            let v179 = v178 * 4u;
            let v180 = v179 >> 2u;
            let v181 = CS[(v180 * 4u) >> 2u];
            let v182 = v166 & 1u;
            let v183 = v182 * 16u;
            let v184 = v183 & 31u;
            let v185 = v181 >> v184;
            let v186 = v185 & 65535u;
            p32 = v186;
            break;
          }
          let v187 = v166 >> 2u;
          let v188 = v187 * 4u;
          let v189 = v188 >> 2u;
          let v190 = CS[(v189 * 4u) >> 2u];
          let v191 = v166 & 3u;
          let v192 = v191 * 8u;
          let v193 = v192 & 31u;
          let v194 = v190 >> v193;
          let v195 = v194 & 255u;
          p32 = v195;
          break;
        }
        loop {
          if v122 {
            loop {
              let v196 = p32 & 32768u;
              let v197 = v196 << 16u;
              let v198 = p32 >> 10u;
              let v199 = v198 & 31u;
              let v200 = p32 & 1023u;
              let v201 = (v199 == 31u);
              if v201 {
                let v202 = v197 | 2139095040u;
                let v203 = v200 << 13u;
                let v204 = v202 | v203;
                let v205 = bitcast<f32>(v204);
                p33 = v205;
                break;
              }
              let v206 = (v199 == 0u);
              if v206 {
                let v207 = (v200 == 0u);
                if v207 {
                  let v208 = bitcast<f32>(v197);
                  p33 = v208;
                  break;
                }
                let v209 = f32(v200);
                let v210 = v209 * 5.9604645E-8f;
                let v211 = bitcast<u32>(v210);
                let v212 = v211 | v197;
                let v213 = bitcast<f32>(v212);
                p33 = v213;
                break;
              }
              let v214 = v199 + 112u;
              let v215 = v214 << 23u;
              let v216 = v197 | v215;
              let v217 = v200 << 13u;
              let v218 = v216 | v217;
              let v219 = bitcast<f32>(v218);
              p33 = v219;
              break;
            }
            p34 = p33;
            break;
          }
          let v220 = (v121 == 2u);
          if v220 {
            let v221 = p32 << 16u;
            let v222 = bitcast<f32>(v221);
            p34 = v222;
            break;
          }
          let v223 = bitcast<f32>(p32);
          p34 = v223;
          break;
        }
        let v224 = bitcast<u32>(p34);
        let v225 = v224 & 2139095040u;
        let v226 = (v225 == 2139095040u);
        if v226 {
          let v227 = v224 & 8388607u;
          let v228 = (v227 != 0u);
          p35 = v228;
        } else {
          p35 = v226;
        }
        if p35 {
          p36 = p35;
        } else {
          let v229 = v224 & 2147483647u;
          let v230 = (v229 != 0u);
          p36 = v230;
        }
        p37 = p34;
        p38 = 0u;
        p39 = 0u;
        p40 = p36;
      } else {
        let v231 = (v121 == 5u);
        if v231 {
          let v232 = v166 * 8u;
          let v233 = v232 >> 2u;
          let v234 = CS[(v233 * 4u) >> 2u];
          let v235 = v232 + 4u;
          let v236 = v235 >> 2u;
          let v237 = CS[(v236 * 4u) >> 2u];
          let v238 = v234 | v237;
          let v239 = (v238 != 0u);
          p25 = 0.0f;
          p26 = v234;
          p27 = v237;
          p28 = v239;
        } else {
          let v240 = (v121 == 6u);
          if v240 {
            loop {
              let v241 = v166 >> 2u;
              let v242 = v241 * 4u;
              let v243 = v242 >> 2u;
              let v244 = CS[(v243 * 4u) >> 2u];
              let v245 = v166 & 3u;
              let v246 = v245 * 8u;
              let v247 = v246 & 31u;
              let v248 = v244 >> v247;
              v249 = v248 & 255u;
              break;
            }
            let v250 = (v249 != 0u);
            if v250 {
              p19 = 1u;
            } else {
              p19 = 0u;
            }
            if v250 {
              p20 = 1.0f;
            } else {
              p20 = 0.0f;
            }
            p21 = p20;
            p22 = p19;
            p23 = 0u;
            p24 = v250;
          } else {
            loop {
              let v251 = v166 * 4u;
              let v252 = v251 >> 2u;
              v253 = CS[(v252 * 4u) >> 2u];
              break;
            }
            let v254 = (v121 == 4u);
            if v254 {
              p18 = 0u;
            } else {
              let v255 = v253 & 2147483648u;
              let v256 = (v255 != 0u);
              if v256 {
                p17 = 4294967295u;
              } else {
                p17 = 0u;
              }
              p18 = p17;
            }
            let v257 = (v253 != 0u);
            p21 = 0.0f;
            p22 = v253;
            p23 = p18;
            p24 = v257;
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
      let v258 = (v115 == 6u);
      if v258 {
        if p40 {
          p107 = 1u;
        } else {
          p107 = 0u;
        }
        p108 = p107;
        p109 = 0u;
      } else {
        let v259 = (v115 == 0u);
        if v259 {
          p41 = v259;
        } else {
          p41 = v116;
        }
        if p41 {
          p42 = p41;
        } else {
          let v260 = (v115 == 2u);
          p42 = v260;
        }
        if p42 {
          if p16 {
            p61 = p16;
          } else {
            let v261 = (v121 == 6u);
            p61 = v261;
          }
          if p61 {
            p94 = p37;
          } else {
            let v262 = (v121 == 5u);
            if v262 {
              let v263 = p39 & 2147483648u;
              let v264 = (v263 != 0u);
              if v264 {
                let v265 = ~p38;
                let v266 = v265 + 1u;
                let v267 = ~p39;
                let v268 = (v266 == 0u);
                if v268 {
                  p77 = 1u;
                } else {
                  p77 = 0u;
                }
                let v269 = v267 + p77;
                loop {
                  let v270 = (v269 == 0u);
                  if v270 {
                    p78 = v268;
                  } else {
                    p78 = v270;
                  }
                  if p78 {
                    p91 = 0.0f;
                    break;
                  }
                  let v271 = (v269 != 0u);
                  if v271 {
                    let v272 = firstLeadingBit(v269);
                    let v273 = 31u - v272;
                    p79 = v273;
                  } else {
                    let v274 = firstLeadingBit(v266);
                    let v275 = 63u - v274;
                    p79 = v275;
                  }
                  let v276 = 63u - p79;
                  let v277 = (v276 < 24u);
                  if v277 {
                    let v278 = f32(v266);
                    p91 = v278;
                    break;
                  }
                  let v279 = v276 - 23u;
                  let v280 = (v279 >= 32u);
                  if v280 {
                    let v281 = v279 - 32u;
                    let v282 = v281 & 31u;
                    let v283 = v269 >> v282;
                    let v284 = v279 - 1u;
                    let v285 = (v284 >= 32u);
                    if v285 {
                      let v286 = v284 - 32u;
                      let v287 = v286 & 31u;
                      let v288 = v269 >> v287;
                      let v289 = v288 & 1u;
                      let v290 = (v289 != 0u);
                      p82 = v290;
                    } else {
                      let v291 = v284 & 31u;
                      let v292 = v266 >> v291;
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
                      let v300 = v269 & v299;
                      p83 = v300;
                    } else {
                      p83 = 0u;
                    }
                    if v285 {
                      p84 = v266;
                    } else {
                      let v301 = v284 & 31u;
                      let v302 = 1u << v301;
                      let v303 = v302 - 1u;
                      let v304 = v266 & v303;
                      p84 = v304;
                    }
                    let v305 = p83 | p84;
                    let v306 = (v305 != 0u);
                    p85 = v283;
                    p86 = p82;
                    p87 = v306;
                  } else {
                    let v307 = v279 & 31u;
                    let v308 = v266 >> v307;
                    let v309 = (v279 == 0u);
                    if v309 {
                      p80 = 0u;
                    } else {
                      let v310 = 32u - v279;
                      let v311 = v310 & 31u;
                      let v312 = v269 << v311;
                      p80 = v312;
                    }
                    let v313 = v308 | p80;
                    let v314 = v279 - 1u;
                    let v315 = v314 & 31u;
                    let v316 = v266 >> v315;
                    let v317 = v316 & 1u;
                    let v318 = (v317 != 0u);
                    let v319 = (v314 == 0u);
                    if v319 {
                      p81 = 0u;
                    } else {
                      let v320 = 1u << v315;
                      let v321 = v320 - 1u;
                      let v322 = v266 & v321;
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
                  let v328 = f32(v279);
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
                    let v347 = v342 - 1u;
                    let v348 = (v347 >= 32u);
                    if v348 {
                      let v349 = v347 - 32u;
                      let v350 = v349 & 31u;
                      let v351 = p39 >> v350;
                      let v352 = v351 & 1u;
                      let v353 = (v352 != 0u);
                      p67 = v353;
                    } else {
                      let v354 = v347 & 31u;
                      let v355 = p38 >> v354;
                      let v356 = v355 & 1u;
                      let v357 = (v356 != 0u);
                      p67 = v357;
                    }
                    let v358 = (v347 > 32u);
                    if v358 {
                      let v359 = v347 - 32u;
                      let v360 = v359 & 31u;
                      let v361 = 1u << v360;
                      let v362 = v361 - 1u;
                      let v363 = p39 & v362;
                      p68 = v363;
                    } else {
                      p68 = 0u;
                    }
                    if v348 {
                      p69 = p38;
                    } else {
                      let v364 = v347 & 31u;
                      let v365 = 1u << v364;
                      let v366 = v365 - 1u;
                      let v367 = p38 & v366;
                      p69 = v367;
                    }
                    let v368 = p68 | p69;
                    let v369 = (v368 != 0u);
                    p70 = v346;
                    p71 = p67;
                    p72 = v369;
                  } else {
                    let v370 = v342 & 31u;
                    let v371 = p38 >> v370;
                    let v372 = (v342 == 0u);
                    if v372 {
                      p65 = 0u;
                    } else {
                      let v373 = 32u - v342;
                      let v374 = v373 & 31u;
                      let v375 = p39 << v374;
                      p65 = v375;
                    }
                    let v376 = v371 | p65;
                    let v377 = v342 - 1u;
                    let v378 = v377 & 31u;
                    let v379 = p38 >> v378;
                    let v380 = v379 & 1u;
                    let v381 = (v380 != 0u);
                    let v382 = (v377 == 0u);
                    if v382 {
                      p66 = 0u;
                    } else {
                      let v383 = 1u << v378;
                      let v384 = v383 - 1u;
                      let v385 = p38 & v384;
                      p66 = v385;
                    }
                    let v386 = (p66 != 0u);
                    p70 = v376;
                    p71 = v381;
                    p72 = v386;
                  }
                  if p71 {
                    if p72 {
                      p73 = p72;
                    } else {
                      let v387 = p70 & 1u;
                      let v388 = (v387 != 0u);
                      p73 = v388;
                    }
                    p74 = p73;
                  } else {
                    p74 = p71;
                  }
                  if p74 {
                    let v389 = p70 + 1u;
                    p75 = v389;
                  } else {
                    p75 = p70;
                  }
                  let v390 = f32(p75);
                  let v391 = f32(v342);
                  let v392 = exp2(v391);
                  let v393 = v390 * v392;
                  p76 = v393;
                  break;
                }
                p92 = p76;
              }
              p93 = p92;
            } else {
              let v394 = (v121 == 4u);
              if v394 {
                let v395 = f32(p38);
                p62 = v395;
              } else {
                let v396 = i32(p38);
                let v397 = f32(v396);
                p62 = v397;
              }
              p93 = p62;
            }
            p94 = p93;
          }
          loop {
            if v116 {
              loop {
                let v398 = bitcast<u32>(p94);
                let v399 = v398 >> 16u;
                let v400 = v399 & 32768u;
                let v401 = v398 & 2147483647u;
                let v402 = (v401 > 2139095040u);
                if v402 {
                  let v403 = v400 | 32256u;
                  p103 = v403;
                  break;
                }
                let v404 = (v401 >= 1199566848u);
                if v404 {
                  let v405 = v400 | 31744u;
                  p103 = v405;
                  break;
                }
                let v406 = (v401 < 855638017u);
                if v406 {
                  p103 = v400;
                  break;
                }
                let v407 = v401 >> 23u;
                let v408 = (v407 < 113u);
                if v408 {
                  let v409 = v401 & 8388607u;
                  let v410 = v409 | 8388608u;
                  let v411 = 126u - v407;
                  let v412 = v411 & 31u;
                  let v413 = v410 >> v412;
                  let v414 = 1u << v412;
                  let v415 = v414 - 1u;
                  let v416 = v410 & v415;
                  let v417 = v411 - 1u;
                  let v418 = v417 & 31u;
                  let v419 = 1u << v418;
                  let v420 = (v416 > v419);
                  if v420 {
                    p101 = v420;
                  } else {
                    let v421 = (v416 == v419);
                    if v421 {
                      let v422 = v413 & 1u;
                      let v423 = (v422 != 0u);
                      p100 = v423;
                    } else {
                      p100 = v421;
                    }
                    p101 = p100;
                  }
                  if p101 {
                    let v424 = v413 + 1u;
                    p102 = v424;
                  } else {
                    p102 = v413;
                  }
                  let v425 = v400 | p102;
                  p103 = v425;
                  break;
                }
                let v426 = v401 & 8388607u;
                let v427 = v407 - 112u;
                let v428 = v427 << 10u;
                let v429 = v426 >> 13u;
                let v430 = v428 | v429;
                let v431 = v426 & 8191u;
                let v432 = (v431 > 4096u);
                if v432 {
                  p98 = v432;
                } else {
                  let v433 = (v431 == 4096u);
                  if v433 {
                    let v434 = v430 & 1u;
                    let v435 = (v434 != 0u);
                    p97 = v435;
                  } else {
                    p97 = v433;
                  }
                  p98 = p97;
                }
                if p98 {
                  let v436 = v430 + 1u;
                  p99 = v436;
                } else {
                  p99 = v430;
                }
                let v437 = v400 | p99;
                p103 = v437;
                break;
              }
              p104 = p103;
              break;
            }
            let v438 = (v115 == 2u);
            if v438 {
              loop {
                let v439 = bitcast<u32>(p94);
                let v440 = v439 & 2139095040u;
                let v441 = (v440 == 2139095040u);
                if v441 {
                  let v442 = v439 & 8388607u;
                  let v443 = (v442 != 0u);
                  p95 = v443;
                } else {
                  p95 = v441;
                }
                if p95 {
                  let v444 = v439 >> 16u;
                  let v445 = v444 | 64u;
                  let v446 = v445 & 65535u;
                  p96 = v446;
                  break;
                }
                let v447 = v439 + 32767u;
                let v448 = v439 >> 16u;
                let v449 = v448 & 1u;
                let v450 = v447 + v449;
                let v451 = v450 >> 16u;
                p96 = v451;
                break;
              }
              p104 = p96;
              break;
            }
            let v452 = bitcast<u32>(p94);
            p104 = v452;
            break;
          }
          p105 = p104;
          p106 = 0u;
        } else {
          let v453 = (v115 == 3u);
          if v453 {
            if p16 {
              let v454 = trunc(p37);
              let v455 = bitcast<u32>(p37);
              let v456 = v455 & 2139095040u;
              let v457 = (v456 == 2139095040u);
              if v457 {
                let v458 = v455 & 8388607u;
                let v459 = (v458 != 0u);
                p54 = v459;
              } else {
                p54 = v457;
              }
              if p54 {
                p57 = 0u;
              } else {
                let v460 = (v454 >= 2147483600.0f);
                if v460 {
                  p56 = 2147483647u;
                } else {
                  let v461 = (v454 <= -2147483600.0f);
                  if v461 {
                    p55 = 2147483648u;
                  } else {
                    let v462 = i32(v454);
                    let v463 = u32(v462);
                    p55 = v463;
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
            let v464 = (v115 == 5u);
            if v464 {
              if p16 {
                loop {
                  let v465 = bitcast<u32>(p37);
                  let v466 = v465 & 2139095040u;
                  let v467 = (v466 == 2139095040u);
                  if v467 {
                    let v468 = v465 & 8388607u;
                    let v469 = (v468 != 0u);
                    p44 = v469;
                  } else {
                    p44 = v467;
                  }
                  if p44 {
                    p48 = 0u;
                    p49 = 0u;
                    break;
                  }
                  let v470 = (p37 >= 9.223372E18f);
                  if v470 {
                    p48 = 4294967295u;
                    p49 = 2147483647u;
                    break;
                  }
                  let v471 = (p37 <= -9.223372E18f);
                  if v471 {
                    p48 = 0u;
                    p49 = 2147483648u;
                    break;
                  }
                  let v472 = trunc(p37);
                  let v473 = abs(v472);
                  let v474 = v473 / 4294967300.0f;
                  let v475 = floor(v474);
                  let v476 = u32(v475);
                  let v477 = f32(v476);
                  let v478 = v477 * 4294967300.0f;
                  let v479 = v473 - v478;
                  let v480 = u32(v479);
                  let v481 = (p37 < 0.0f);
                  if v481 {
                    let v482 = ~v480;
                    let v483 = v482 + 1u;
                    let v484 = ~v476;
                    let v485 = (v483 == 0u);
                    if v485 {
                      p45 = 1u;
                    } else {
                      p45 = 0u;
                    }
                    let v486 = v484 + p45;
                    p46 = v483;
                    p47 = v486;
                  } else {
                    p46 = v480;
                    p47 = v476;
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
                let v487 = trunc(p37);
                let v488 = clamp(v487, 0.0f, 4294967000.0f);
                let v489 = i32(v488);
                let v490 = u32(v489);
                p43 = v490;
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
      if v127 {
        let v491 = cpar[0][2];
        let v492 = v491 + v165;
        let v493 = v492 * 8u;
        let v494 = v493 >> 2u;
        CD[(v494 * 4u) >> 2u] = p108;
        let v495 = v493 + 4u;
        let v496 = v495 >> 2u;
        CD[(v496 * 4u) >> 2u] = p109;
        p12 = true;
        break;
      }
      if v148 {
        let v497 = p3 * 8u;
        let v498 = p11 * v497;
        let v499 = (p3 == 2u);
        if v499 {
          p110 = 65535u;
        } else {
          p110 = 255u;
        }
        let v500 = v498 & 31u;
        let v501 = p110 << v500;
        let v502 = ~v501;
        let v503 = p10 & v502;
        let v504 = p108 << v500;
        let v505 = v504 & v501;
        let v506 = v503 | v505;
        p111 = v506;
      } else {
        p111 = p108;
      }
      p112 = p111;
      continuing {
        v507 = p11 + 1u;
        p10 = p112;
        p11 = v507;
      }
    }
    if p12 {
      break;
    }
    let v508 = v139 * 4u;
    let v509 = v508 >> 2u;
    CD[(v509 * 4u) >> 2u] = p10;
    break;
  }
  return;
}
