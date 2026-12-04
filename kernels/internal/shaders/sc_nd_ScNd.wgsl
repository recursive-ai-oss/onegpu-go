var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> kErfInv: array<f32, 80>;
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
  var v254: u32;
  var v557: u32;
  let v104 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v104;
  let v105 = a_ScNd_gid;
  let v106 = a_ScNd_tid;
  loop {
    let v107 = np[2][0];
    let v108 = v105[1];
    let v109 = v108 * v107;
    let v110 = v105[0];
    let v111 = v109 + v110;
    let v112 = v111 * 256u;
    let v113 = v106[0];
    let v114 = v112 + v113;
    let v115 = (v114 == 0u);
    if v115 {
      let v116 = np[2][1];
      let v117 = (v116 != 0u);
      p1 = v117;
    } else {
      p1 = v115;
    }
    if p1 {
      let v118 = np[2][1];
      atomicStore(&NS[1], v118);
    }
    let v119 = np[0][1];
    let v120 = (v114 >= v119);
    if v120 {
      break;
    }
    let v121 = np[0][0];
    let v122 = (v121 == 1u);
    if v122 {
      let v123 = np[3][0];
      let v124 = v114 / v123;
      let v125 = v114 % v123;
      loop {
        p54 = 0u;
        p55 = 0u;
        loop {
          let v126 = (p55 < 6u);
          if !(v126) {
            p56 = false;
            break;
          }
          let v127 = np[2][2];
          let v128 = (p55 < v127);
          if v128 {
            let v129 = np[1][0];
            let v130 = np[1][1];
            let v131 = v124 * v127;
            let v132 = v130 + v131;
            let v133 = v132 + p55;
            loop {
              let v134 = (v129 == 8u);
              if v134 {
                let v135 = v133 * 8u;
                let v136 = v135 >> 2u;
                let v137 = NI[(v136 * 4u) >> 2u];
                let v138 = v135 + 4u;
                let v139 = v138 >> 2u;
                let v140 = NI[(v139 * 4u) >> 2u];
                let v141 = i32(v137);
                let v142 = v137 & 2147483648u;
                let v143 = (v142 != 0u);
                if v143 {
                  p96 = 4294967295u;
                } else {
                  p96 = 0u;
                }
                let v144 = (v140 == p96);
                p97 = v144;
                p98 = v141;
                break;
              }
              let v145 = v133 * 4u;
              let v146 = v145 >> 2u;
              let v147 = NI[(v146 * 4u) >> 2u];
              let v148 = i32(v147);
              p97 = true;
              p98 = v148;
              break;
            }
            let v149 = !p97;
            if v149 {
              p101 = u32();
              p102 = v149;
            } else {
              let v150 = np[(p55 * 4u + 56u) >> 4u][((p55 * 4u + 56u) >> 2u) & 3u];
              loop {
                let v151 = i32(v150);
                let v152 = (p98 < 0i);
                if v152 {
                  let v153 = -v151;
                  let v154 = (p98 < v153);
                  if v154 {
                    p99 = false;
                    p100 = 0u;
                    break;
                  }
                  let v155 = p98 + v151;
                  let v156 = u32(v155);
                  p99 = true;
                  p100 = v156;
                  break;
                }
                let v157 = (p98 >= v151);
                if v157 {
                  p99 = false;
                  p100 = 0u;
                  break;
                }
                let v158 = u32(p98);
                p99 = true;
                p100 = v158;
                break;
              }
              let v159 = !p99;
              p101 = p100;
              p102 = v159;
            }
            if p102 {
              let v160 = (v125 == 0u);
              if v160 {
                let v161 = np[2][1];
                let v162 = (v161 != 0u);
                p104 = v162;
              } else {
                p104 = v160;
              }
              if p104 {
                let v163 = v131 + p55;
                let v164 = atomicMin(&NS[0], v163);
              }
              p56 = true;
              break;
            }
            let v165 = np[(p55 * 4u + 80u) >> 4u][((p55 * 4u + 80u) >> 2u) & 3u];
            let v166 = p101 * v165;
            let v167 = p54 + v166;
            p103 = v167;
          } else {
            p103 = p54;
          }
          continuing {
            let v168 = p55 + 1u;
            p54 = p103;
            p55 = v168;
          }
        }
        if p56 {
          break;
        }
        let v169 = np[0][2];
        let v170 = np[0][3];
        let v171 = np[1][3];
        let v172 = v171 + p54;
        let v173 = v172 + v125;
        let v174 = np[1][2];
        let v175 = v124 * v123;
        let v176 = v174 + v175;
        let v177 = v176 + v125;
        loop {
          let v178 = (v169 == 5u);
          if v178 {
            let v179 = v177 * 8u;
            let v180 = v179 >> 2u;
            let v181 = NU[(v180 * 4u) >> 2u];
            let v182 = v179 + 4u;
            let v183 = v182 >> 2u;
            let v184 = NU[(v183 * 4u) >> 2u];
            let v185 = (v170 == 0u);
            if v185 {
              let v186 = v173 * 8u;
              let v187 = v186 >> 2u;
              atomicStore(&NO[(v187 * 4u) >> 2u], v181);
              let v188 = v186 + 4u;
              let v189 = v188 >> 2u;
              atomicStore(&NO[(v189 * 4u) >> 2u], v184);
              break;
            }
            let v190 = v173 * 8u;
            let v191 = v190 >> 2u;
            let v192 = atomicLoad(&NO[(v191 * 4u) >> 2u]);
            let v193 = v190 + 4u;
            let v194 = v193 >> 2u;
            let v195 = atomicLoad(&NO[(v194 * 4u) >> 2u]);
            loop {
              let v196 = (v170 == 1u);
              if v196 {
                let v197 = v192 + v181;
                let v198 = v195 + v184;
                let v199 = (v197 < v192);
                if v199 {
                  p93 = 1u;
                } else {
                  p93 = 0u;
                }
                let v200 = v198 + p93;
                p94 = v197;
                p95 = v200;
                break;
              }
              let v201 = (v170 == 2u);
              if v201 {
                let v202 = v192 & 65535u;
                let v203 = v192 >> 16u;
                let v204 = v181 & 65535u;
                let v205 = v181 >> 16u;
                let v206 = v202 * v204;
                let v207 = v202 * v205;
                let v208 = v203 * v204;
                let v209 = v203 * v205;
                let v210 = v206 >> 16u;
                let v211 = v207 & 65535u;
                let v212 = v210 + v211;
                let v213 = v208 & 65535u;
                let v214 = v212 + v213;
                let v215 = v206 & 65535u;
                let v216 = v214 << 16u;
                let v217 = v215 | v216;
                let v218 = v207 >> 16u;
                let v219 = v209 + v218;
                let v220 = v208 >> 16u;
                let v221 = v219 + v220;
                let v222 = v214 >> 16u;
                let v223 = v221 + v222;
                let v224 = v192 * v184;
                let v225 = v195 * v181;
                let v226 = v224 + v225;
                let v227 = v223 + v226;
                p94 = v217;
                p95 = v227;
                break;
              }
              let v228 = (v170 == 3u);
              if v228 {
                loop {
                  let v229 = v184 & 2147483648u;
                  let v230 = (v229 != 0u);
                  let v231 = v195 & 2147483648u;
                  let v232 = (v231 != 0u);
                  let v233 = (v230 != v232);
                  if v233 {
                    p90 = v230;
                    break;
                  }
                  let v234 = (v184 < v195);
                  if v234 {
                    p89 = v234;
                  } else {
                    let v235 = (v184 == v195);
                    if v235 {
                      let v236 = (v181 < v192);
                      p88 = v236;
                    } else {
                      p88 = v235;
                    }
                    p89 = p88;
                  }
                  p90 = p89;
                  break;
                }
                if p90 {
                  p91 = v181;
                  p92 = v184;
                } else {
                  p91 = v192;
                  p92 = v195;
                }
                p94 = p91;
                p95 = p92;
                break;
              }
              loop {
                let v237 = v195 & 2147483648u;
                let v238 = (v237 != 0u);
                let v239 = v184 & 2147483648u;
                let v240 = (v239 != 0u);
                let v241 = (v238 != v240);
                if v241 {
                  p85 = v238;
                  break;
                }
                let v242 = (v195 < v184);
                if v242 {
                  p84 = v242;
                } else {
                  let v243 = (v195 == v184);
                  if v243 {
                    let v244 = (v192 < v181);
                    p83 = v244;
                  } else {
                    p83 = v243;
                  }
                  p84 = p83;
                }
                p85 = p84;
                break;
              }
              if p85 {
                p86 = v181;
                p87 = v184;
              } else {
                p86 = v192;
                p87 = v195;
              }
              p94 = p86;
              p95 = p87;
              break;
            }
            atomicStore(&NO[(v191 * 4u) >> 2u], p94);
            atomicStore(&NO[(v194 * 4u) >> 2u], p95);
            break;
          }
          let v245 = (v169 == 1u);
          if v245 {
            loop {
              let v246 = v177 >> 1u;
              let v247 = v246 * 4u;
              let v248 = v247 >> 2u;
              let v249 = NU[(v248 * 4u) >> 2u];
              let v250 = v177 & 1u;
              let v251 = v250 * 16u;
              let v252 = v251 & 31u;
              let v253 = v249 >> v252;
              v254 = v253 & 65535u;
              break;
            }
            let v255 = v173 & 1u;
            let v256 = v173 >> 1u;
            let v257 = v256 * 4u;
            p66 = 0u;
            loop {
              let v258 = (p66 < 1000000u);
              if !(v258) {
                break;
              }
              let v259 = v257 >> 2u;
              let v260 = atomicLoad(&NO[(v259 * 4u) >> 2u]);
              let v261 = v255 * 16u;
              let v262 = v261 & 31u;
              let v263 = v260 >> v262;
              let v264 = v263 & 65535u;
              let v265 = (v170 != 0u);
              if v265 {
                loop {
                  let v266 = v264 & 32768u;
                  let v267 = v266 << 16u;
                  let v268 = v264 >> 10u;
                  let v269 = v268 & 31u;
                  let v270 = v264 & 1023u;
                  let v271 = (v269 == 31u);
                  if v271 {
                    let v272 = v267 | 2139095040u;
                    let v273 = v270 << 13u;
                    let v274 = v272 | v273;
                    let v275 = bitcast<f32>(v274);
                    p67 = v275;
                    break;
                  }
                  let v276 = (v269 == 0u);
                  if v276 {
                    let v277 = (v270 == 0u);
                    if v277 {
                      let v278 = bitcast<f32>(v267);
                      p67 = v278;
                      break;
                    }
                    let v279 = f32(v270);
                    let v280 = v279 * 5.9604645E-8f;
                    let v281 = bitcast<u32>(v280);
                    let v282 = v281 | v267;
                    let v283 = bitcast<f32>(v282);
                    p67 = v283;
                    break;
                  }
                  let v284 = v269 + 112u;
                  let v285 = v284 << 23u;
                  let v286 = v267 | v285;
                  let v287 = v270 << 13u;
                  let v288 = v286 | v287;
                  let v289 = bitcast<f32>(v288);
                  p67 = v289;
                  break;
                }
                loop {
                  let v290 = v254 & 32768u;
                  let v291 = v290 << 16u;
                  let v292 = v254 >> 10u;
                  let v293 = v292 & 31u;
                  let v294 = v254 & 1023u;
                  let v295 = (v293 == 31u);
                  if v295 {
                    let v296 = v291 | 2139095040u;
                    let v297 = v294 << 13u;
                    let v298 = v296 | v297;
                    let v299 = bitcast<f32>(v298);
                    p68 = v299;
                    break;
                  }
                  let v300 = (v293 == 0u);
                  if v300 {
                    let v301 = (v294 == 0u);
                    if v301 {
                      let v302 = bitcast<f32>(v291);
                      p68 = v302;
                      break;
                    }
                    let v303 = f32(v294);
                    let v304 = v303 * 5.9604645E-8f;
                    let v305 = bitcast<u32>(v304);
                    let v306 = v305 | v291;
                    let v307 = bitcast<f32>(v306);
                    p68 = v307;
                    break;
                  }
                  let v308 = v293 + 112u;
                  let v309 = v308 << 23u;
                  let v310 = v291 | v309;
                  let v311 = v294 << 13u;
                  let v312 = v310 | v311;
                  let v313 = bitcast<f32>(v312);
                  p68 = v313;
                  break;
                }
                loop {
                  let v314 = (v170 == 1u);
                  if v314 {
                    let v315 = p67 + p68;
                    p74 = v315;
                    break;
                  }
                  let v316 = (v170 == 2u);
                  if v316 {
                    let v317 = p67 * p68;
                    p74 = v317;
                    break;
                  }
                  let v318 = bitcast<u32>(p67);
                  let v319 = v318 & 2139095040u;
                  let v320 = (v319 == 2139095040u);
                  if v320 {
                    let v321 = v318 & 8388607u;
                    let v322 = (v321 != 0u);
                    p69 = v322;
                  } else {
                    p69 = v320;
                  }
                  if p69 {
                    p71 = p69;
                  } else {
                    let v323 = bitcast<u32>(p68);
                    let v324 = v323 & 2139095040u;
                    let v325 = (v324 == 2139095040u);
                    if v325 {
                      let v326 = v323 & 8388607u;
                      let v327 = (v326 != 0u);
                      p70 = v327;
                    } else {
                      p70 = v325;
                    }
                    p71 = p70;
                  }
                  if p71 {
                    p74 = bitcast<f32>(const_bits_7fc00000);
                    break;
                  }
                  let v328 = bitcast<u32>(p68);
                  let v329 = v318 | v328;
                  let v330 = v329 & 2147483647u;
                  let v331 = (v330 == 0u);
                  if v331 {
                    p74 = p67;
                    break;
                  }
                  let v332 = (v170 == 3u);
                  if v332 {
                    let v333 = (p68 < p67);
                    if v333 {
                      p73 = p68;
                    } else {
                      p73 = p67;
                    }
                    p74 = p73;
                    break;
                  }
                  let v334 = (p68 > p67);
                  if v334 {
                    p72 = p68;
                  } else {
                    p72 = p67;
                  }
                  p74 = p72;
                  break;
                }
                loop {
                  let v335 = bitcast<u32>(p74);
                  let v336 = v335 >> 16u;
                  let v337 = v336 & 32768u;
                  let v338 = v335 & 2147483647u;
                  let v339 = (v338 > 2139095040u);
                  if v339 {
                    let v340 = v337 | 32256u;
                    p81 = v340;
                    break;
                  }
                  let v341 = (v338 >= 1199566848u);
                  if v341 {
                    let v342 = v337 | 31744u;
                    p81 = v342;
                    break;
                  }
                  let v343 = (v338 < 855638017u);
                  if v343 {
                    p81 = v337;
                    break;
                  }
                  let v344 = v338 >> 23u;
                  let v345 = (v344 < 113u);
                  if v345 {
                    let v346 = v338 & 8388607u;
                    let v347 = v346 | 8388608u;
                    let v348 = 126u - v344;
                    let v349 = v348 & 31u;
                    let v350 = v347 >> v349;
                    let v351 = 1u << v349;
                    let v352 = v351 - 1u;
                    let v353 = v347 & v352;
                    let v354 = v348 - 1u;
                    let v355 = v354 & 31u;
                    let v356 = 1u << v355;
                    let v357 = (v353 > v356);
                    if v357 {
                      p79 = v357;
                    } else {
                      let v358 = (v353 == v356);
                      if v358 {
                        let v359 = v350 & 1u;
                        let v360 = (v359 != 0u);
                        p78 = v360;
                      } else {
                        p78 = v358;
                      }
                      p79 = p78;
                    }
                    if p79 {
                      let v361 = v350 + 1u;
                      p80 = v361;
                    } else {
                      p80 = v350;
                    }
                    let v362 = v337 | p80;
                    p81 = v362;
                    break;
                  }
                  let v363 = v338 & 8388607u;
                  let v364 = v344 - 112u;
                  let v365 = v364 << 10u;
                  let v366 = v363 >> 13u;
                  let v367 = v365 | v366;
                  let v368 = v363 & 8191u;
                  let v369 = (v368 > 4096u);
                  if v369 {
                    p76 = v369;
                  } else {
                    let v370 = (v368 == 4096u);
                    if v370 {
                      let v371 = v367 & 1u;
                      let v372 = (v371 != 0u);
                      p75 = v372;
                    } else {
                      p75 = v370;
                    }
                    p76 = p75;
                  }
                  if p76 {
                    let v373 = v367 + 1u;
                    p77 = v373;
                  } else {
                    p77 = v367;
                  }
                  let v374 = v337 | p77;
                  p81 = v374;
                  break;
                }
                p82 = p81;
              } else {
                p82 = v254;
              }
              let v375 = 65535u << v262;
              let v376 = ~v375;
              let v377 = v260 & v376;
              let v378 = p82 << v262;
              let v379 = v378 & v375;
              let v380 = v377 | v379;
              var v381: u32;
              loop {
                let v382 = atomicCompareExchangeWeak(&NO[(v259 * 4u) >> 2u], v260, v380);
                if v382.exchanged || v382.old_value != v260 {
                  v381 = v382.old_value;
                  break;
                }
              }
              let v383 = v381;
              let v384 = (v383 == v260);
              if v384 {
                break;
              }
              continuing {
                let v385 = p66 + 1u;
                p66 = v385;
              }
            }
            break;
          }
          let v386 = v177 * 4u;
          let v387 = v386 >> 2u;
          let v388 = NU[(v387 * 4u) >> 2u];
          let v389 = (v170 == 0u);
          if v389 {
            let v390 = v173 * 4u;
            let v391 = v390 >> 2u;
            atomicStore(&NO[(v391 * 4u) >> 2u], v388);
            break;
          }
          let v392 = v173 * 4u;
          let v393 = v392 >> 2u;
          let v394 = atomicLoad(&NO[(v393 * 4u) >> 2u]);
          let v395 = (v169 == 0u);
          if v395 {
            let v396 = bitcast<f32>(v394);
            let v397 = bitcast<f32>(v388);
            loop {
              let v398 = (v170 == 1u);
              if v398 {
                let v399 = v396 + v397;
                p65 = v399;
                break;
              }
              let v400 = (v170 == 2u);
              if v400 {
                let v401 = v396 * v397;
                p65 = v401;
                break;
              }
              let v402 = v394 & 2139095040u;
              let v403 = (v402 == 2139095040u);
              if v403 {
                let v404 = v394 & 8388607u;
                let v405 = (v404 != 0u);
                p60 = v405;
              } else {
                p60 = v403;
              }
              if p60 {
                p62 = p60;
              } else {
                let v406 = v388 & 2139095040u;
                let v407 = (v406 == 2139095040u);
                if v407 {
                  let v408 = v388 & 8388607u;
                  let v409 = (v408 != 0u);
                  p61 = v409;
                } else {
                  p61 = v407;
                }
                p62 = p61;
              }
              if p62 {
                p65 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v410 = v394 | v388;
              let v411 = v410 & 2147483647u;
              let v412 = (v411 == 0u);
              if v412 {
                p65 = v396;
                break;
              }
              let v413 = (v170 == 3u);
              if v413 {
                let v414 = (v397 < v396);
                if v414 {
                  p64 = v397;
                } else {
                  p64 = v396;
                }
                p65 = p64;
                break;
              }
              let v415 = (v397 > v396);
              if v415 {
                p63 = v397;
              } else {
                p63 = v396;
              }
              p65 = p63;
              break;
            }
            let v416 = bitcast<u32>(p65);
            atomicStore(&NO[(v393 * 4u) >> 2u], v416);
          } else {
            let v417 = i32(v394);
            let v418 = i32(v388);
            loop {
              let v419 = (v170 == 1u);
              if v419 {
                let v420 = v417 + v418;
                p59 = v420;
                break;
              }
              let v421 = (v170 == 2u);
              if v421 {
                let v422 = v417 * v418;
                p59 = v422;
                break;
              }
              let v423 = (v170 == 3u);
              if v423 {
                let v424 = (v418 < v417);
                if v424 {
                  p58 = v418;
                } else {
                  p58 = v417;
                }
                p59 = p58;
                break;
              }
              let v425 = (v418 > v417);
              if v425 {
                p57 = v418;
              } else {
                p57 = v417;
              }
              p59 = p57;
              break;
            }
            let v426 = u32(p59);
            atomicStore(&NO[(v393 * 4u) >> 2u], v426);
          }
          break;
        }
        break;
      }
      break;
    }
    p2 = 0u;
    loop {
      let v427 = np[2][3];
      let v428 = (p2 < v427);
      if !(v428) {
        break;
      }
      loop {
        p3 = 0u;
        p4 = 0u;
        loop {
          let v429 = (p4 < 6u);
          if !(v429) {
            p5 = false;
            break;
          }
          let v430 = np[2][2];
          let v431 = (p4 < v430);
          if v431 {
            let v432 = np[1][0];
            let v433 = np[1][1];
            let v434 = p2 * v430;
            let v435 = v433 + v434;
            let v436 = v435 + p4;
            loop {
              let v437 = (v432 == 8u);
              if v437 {
                let v438 = v436 * 8u;
                let v439 = v438 >> 2u;
                let v440 = NI[(v439 * 4u) >> 2u];
                let v441 = v438 + 4u;
                let v442 = v441 >> 2u;
                let v443 = NI[(v442 * 4u) >> 2u];
                let v444 = i32(v440);
                let v445 = v440 & 2147483648u;
                let v446 = (v445 != 0u);
                if v446 {
                  p45 = 4294967295u;
                } else {
                  p45 = 0u;
                }
                let v447 = (v443 == p45);
                p46 = v447;
                p47 = v444;
                break;
              }
              let v448 = v436 * 4u;
              let v449 = v448 >> 2u;
              let v450 = NI[(v449 * 4u) >> 2u];
              let v451 = i32(v450);
              p46 = true;
              p47 = v451;
              break;
            }
            let v452 = !p46;
            if v452 {
              p50 = u32();
              p51 = v452;
            } else {
              let v453 = np[(p4 * 4u + 56u) >> 4u][((p4 * 4u + 56u) >> 2u) & 3u];
              loop {
                let v454 = i32(v453);
                let v455 = (p47 < 0i);
                if v455 {
                  let v456 = -v454;
                  let v457 = (p47 < v456);
                  if v457 {
                    p48 = false;
                    p49 = 0u;
                    break;
                  }
                  let v458 = p47 + v454;
                  let v459 = u32(v458);
                  p48 = true;
                  p49 = v459;
                  break;
                }
                let v460 = (p47 >= v454);
                if v460 {
                  p48 = false;
                  p49 = 0u;
                  break;
                }
                let v461 = u32(p47);
                p48 = true;
                p49 = v461;
                break;
              }
              let v462 = !p48;
              p50 = p49;
              p51 = v462;
            }
            if p51 {
              if v115 {
                let v463 = np[2][1];
                let v464 = (v463 != 0u);
                p53 = v464;
              } else {
                p53 = v115;
              }
              if p53 {
                let v465 = v434 + p4;
                let v466 = atomicMin(&NS[0], v465);
              }
              p5 = true;
              break;
            }
            let v467 = np[(p4 * 4u + 80u) >> 4u][((p4 * 4u + 80u) >> 2u) & 3u];
            let v468 = p50 * v467;
            let v469 = p3 + v468;
            p52 = v469;
          } else {
            p52 = p3;
          }
          continuing {
            let v470 = p4 + 1u;
            p3 = p52;
            p4 = v470;
          }
        }
        if p5 {
          break;
        }
        let v471 = np[0][2];
        let v472 = np[0][3];
        let v473 = np[1][3];
        let v474 = v473 + p3;
        let v475 = v474 + v114;
        let v476 = np[1][2];
        let v477 = np[3][0];
        let v478 = p2 * v477;
        let v479 = v476 + v478;
        let v480 = v479 + v114;
        loop {
          let v481 = (v471 == 5u);
          if v481 {
            let v482 = v480 * 8u;
            let v483 = v482 >> 2u;
            let v484 = NU[(v483 * 4u) >> 2u];
            let v485 = v482 + 4u;
            let v486 = v485 >> 2u;
            let v487 = NU[(v486 * 4u) >> 2u];
            let v488 = (v472 == 0u);
            if v488 {
              let v489 = v475 * 8u;
              let v490 = v489 >> 2u;
              atomicStore(&NO[(v490 * 4u) >> 2u], v484);
              let v491 = v489 + 4u;
              let v492 = v491 >> 2u;
              atomicStore(&NO[(v492 * 4u) >> 2u], v487);
              break;
            }
            let v493 = v475 * 8u;
            let v494 = v493 >> 2u;
            let v495 = atomicLoad(&NO[(v494 * 4u) >> 2u]);
            let v496 = v493 + 4u;
            let v497 = v496 >> 2u;
            let v498 = atomicLoad(&NO[(v497 * 4u) >> 2u]);
            loop {
              let v499 = (v472 == 1u);
              if v499 {
                let v500 = v495 + v484;
                let v501 = v498 + v487;
                let v502 = (v500 < v495);
                if v502 {
                  p42 = 1u;
                } else {
                  p42 = 0u;
                }
                let v503 = v501 + p42;
                p43 = v500;
                p44 = v503;
                break;
              }
              let v504 = (v472 == 2u);
              if v504 {
                let v505 = v495 & 65535u;
                let v506 = v495 >> 16u;
                let v507 = v484 & 65535u;
                let v508 = v484 >> 16u;
                let v509 = v505 * v507;
                let v510 = v505 * v508;
                let v511 = v506 * v507;
                let v512 = v506 * v508;
                let v513 = v509 >> 16u;
                let v514 = v510 & 65535u;
                let v515 = v513 + v514;
                let v516 = v511 & 65535u;
                let v517 = v515 + v516;
                let v518 = v509 & 65535u;
                let v519 = v517 << 16u;
                let v520 = v518 | v519;
                let v521 = v510 >> 16u;
                let v522 = v512 + v521;
                let v523 = v511 >> 16u;
                let v524 = v522 + v523;
                let v525 = v517 >> 16u;
                let v526 = v524 + v525;
                let v527 = v495 * v487;
                let v528 = v498 * v484;
                let v529 = v527 + v528;
                let v530 = v526 + v529;
                p43 = v520;
                p44 = v530;
                break;
              }
              let v531 = (v472 == 3u);
              if v531 {
                loop {
                  let v532 = v487 & 2147483648u;
                  let v533 = (v532 != 0u);
                  let v534 = v498 & 2147483648u;
                  let v535 = (v534 != 0u);
                  let v536 = (v533 != v535);
                  if v536 {
                    p39 = v533;
                    break;
                  }
                  let v537 = (v487 < v498);
                  if v537 {
                    p38 = v537;
                  } else {
                    let v538 = (v487 == v498);
                    if v538 {
                      let v539 = (v484 < v495);
                      p37 = v539;
                    } else {
                      p37 = v538;
                    }
                    p38 = p37;
                  }
                  p39 = p38;
                  break;
                }
                if p39 {
                  p40 = v484;
                  p41 = v487;
                } else {
                  p40 = v495;
                  p41 = v498;
                }
                p43 = p40;
                p44 = p41;
                break;
              }
              loop {
                let v540 = v498 & 2147483648u;
                let v541 = (v540 != 0u);
                let v542 = v487 & 2147483648u;
                let v543 = (v542 != 0u);
                let v544 = (v541 != v543);
                if v544 {
                  p34 = v541;
                  break;
                }
                let v545 = (v498 < v487);
                if v545 {
                  p33 = v545;
                } else {
                  let v546 = (v498 == v487);
                  if v546 {
                    let v547 = (v495 < v484);
                    p32 = v547;
                  } else {
                    p32 = v546;
                  }
                  p33 = p32;
                }
                p34 = p33;
                break;
              }
              if p34 {
                p35 = v484;
                p36 = v487;
              } else {
                p35 = v495;
                p36 = v498;
              }
              p43 = p35;
              p44 = p36;
              break;
            }
            atomicStore(&NO[(v494 * 4u) >> 2u], p43);
            atomicStore(&NO[(v497 * 4u) >> 2u], p44);
            break;
          }
          let v548 = (v471 == 1u);
          if v548 {
            loop {
              let v549 = v480 >> 1u;
              let v550 = v549 * 4u;
              let v551 = v550 >> 2u;
              let v552 = NU[(v551 * 4u) >> 2u];
              let v553 = v480 & 1u;
              let v554 = v553 * 16u;
              let v555 = v554 & 31u;
              let v556 = v552 >> v555;
              v557 = v556 & 65535u;
              break;
            }
            let v558 = v475 & 1u;
            let v559 = v475 >> 1u;
            let v560 = v559 * 4u;
            p15 = 0u;
            loop {
              let v561 = (p15 < 1000000u);
              if !(v561) {
                break;
              }
              let v562 = v560 >> 2u;
              let v563 = atomicLoad(&NO[(v562 * 4u) >> 2u]);
              let v564 = v558 * 16u;
              let v565 = v564 & 31u;
              let v566 = v563 >> v565;
              let v567 = v566 & 65535u;
              let v568 = (v472 != 0u);
              if v568 {
                loop {
                  let v569 = v567 & 32768u;
                  let v570 = v569 << 16u;
                  let v571 = v567 >> 10u;
                  let v572 = v571 & 31u;
                  let v573 = v567 & 1023u;
                  let v574 = (v572 == 31u);
                  if v574 {
                    let v575 = v570 | 2139095040u;
                    let v576 = v573 << 13u;
                    let v577 = v575 | v576;
                    let v578 = bitcast<f32>(v577);
                    p16 = v578;
                    break;
                  }
                  let v579 = (v572 == 0u);
                  if v579 {
                    let v580 = (v573 == 0u);
                    if v580 {
                      let v581 = bitcast<f32>(v570);
                      p16 = v581;
                      break;
                    }
                    let v582 = f32(v573);
                    let v583 = v582 * 5.9604645E-8f;
                    let v584 = bitcast<u32>(v583);
                    let v585 = v584 | v570;
                    let v586 = bitcast<f32>(v585);
                    p16 = v586;
                    break;
                  }
                  let v587 = v572 + 112u;
                  let v588 = v587 << 23u;
                  let v589 = v570 | v588;
                  let v590 = v573 << 13u;
                  let v591 = v589 | v590;
                  let v592 = bitcast<f32>(v591);
                  p16 = v592;
                  break;
                }
                loop {
                  let v593 = v557 & 32768u;
                  let v594 = v593 << 16u;
                  let v595 = v557 >> 10u;
                  let v596 = v595 & 31u;
                  let v597 = v557 & 1023u;
                  let v598 = (v596 == 31u);
                  if v598 {
                    let v599 = v594 | 2139095040u;
                    let v600 = v597 << 13u;
                    let v601 = v599 | v600;
                    let v602 = bitcast<f32>(v601);
                    p17 = v602;
                    break;
                  }
                  let v603 = (v596 == 0u);
                  if v603 {
                    let v604 = (v597 == 0u);
                    if v604 {
                      let v605 = bitcast<f32>(v594);
                      p17 = v605;
                      break;
                    }
                    let v606 = f32(v597);
                    let v607 = v606 * 5.9604645E-8f;
                    let v608 = bitcast<u32>(v607);
                    let v609 = v608 | v594;
                    let v610 = bitcast<f32>(v609);
                    p17 = v610;
                    break;
                  }
                  let v611 = v596 + 112u;
                  let v612 = v611 << 23u;
                  let v613 = v594 | v612;
                  let v614 = v597 << 13u;
                  let v615 = v613 | v614;
                  let v616 = bitcast<f32>(v615);
                  p17 = v616;
                  break;
                }
                loop {
                  let v617 = (v472 == 1u);
                  if v617 {
                    let v618 = p16 + p17;
                    p23 = v618;
                    break;
                  }
                  let v619 = (v472 == 2u);
                  if v619 {
                    let v620 = p16 * p17;
                    p23 = v620;
                    break;
                  }
                  let v621 = bitcast<u32>(p16);
                  let v622 = v621 & 2139095040u;
                  let v623 = (v622 == 2139095040u);
                  if v623 {
                    let v624 = v621 & 8388607u;
                    let v625 = (v624 != 0u);
                    p18 = v625;
                  } else {
                    p18 = v623;
                  }
                  if p18 {
                    p20 = p18;
                  } else {
                    let v626 = bitcast<u32>(p17);
                    let v627 = v626 & 2139095040u;
                    let v628 = (v627 == 2139095040u);
                    if v628 {
                      let v629 = v626 & 8388607u;
                      let v630 = (v629 != 0u);
                      p19 = v630;
                    } else {
                      p19 = v628;
                    }
                    p20 = p19;
                  }
                  if p20 {
                    p23 = bitcast<f32>(const_bits_7fc00000);
                    break;
                  }
                  let v631 = bitcast<u32>(p17);
                  let v632 = v621 | v631;
                  let v633 = v632 & 2147483647u;
                  let v634 = (v633 == 0u);
                  if v634 {
                    p23 = p16;
                    break;
                  }
                  let v635 = (v472 == 3u);
                  if v635 {
                    let v636 = (p17 < p16);
                    if v636 {
                      p22 = p17;
                    } else {
                      p22 = p16;
                    }
                    p23 = p22;
                    break;
                  }
                  let v637 = (p17 > p16);
                  if v637 {
                    p21 = p17;
                  } else {
                    p21 = p16;
                  }
                  p23 = p21;
                  break;
                }
                loop {
                  let v638 = bitcast<u32>(p23);
                  let v639 = v638 >> 16u;
                  let v640 = v639 & 32768u;
                  let v641 = v638 & 2147483647u;
                  let v642 = (v641 > 2139095040u);
                  if v642 {
                    let v643 = v640 | 32256u;
                    p30 = v643;
                    break;
                  }
                  let v644 = (v641 >= 1199566848u);
                  if v644 {
                    let v645 = v640 | 31744u;
                    p30 = v645;
                    break;
                  }
                  let v646 = (v641 < 855638017u);
                  if v646 {
                    p30 = v640;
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
                      p28 = v660;
                    } else {
                      let v661 = (v656 == v659);
                      if v661 {
                        let v662 = v653 & 1u;
                        let v663 = (v662 != 0u);
                        p27 = v663;
                      } else {
                        p27 = v661;
                      }
                      p28 = p27;
                    }
                    if p28 {
                      let v664 = v653 + 1u;
                      p29 = v664;
                    } else {
                      p29 = v653;
                    }
                    let v665 = v640 | p29;
                    p30 = v665;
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
                    p25 = v672;
                  } else {
                    let v673 = (v671 == 4096u);
                    if v673 {
                      let v674 = v670 & 1u;
                      let v675 = (v674 != 0u);
                      p24 = v675;
                    } else {
                      p24 = v673;
                    }
                    p25 = p24;
                  }
                  if p25 {
                    let v676 = v670 + 1u;
                    p26 = v676;
                  } else {
                    p26 = v670;
                  }
                  let v677 = v640 | p26;
                  p30 = v677;
                  break;
                }
                p31 = p30;
              } else {
                p31 = v557;
              }
              let v678 = 65535u << v565;
              let v679 = ~v678;
              let v680 = v563 & v679;
              let v681 = p31 << v565;
              let v682 = v681 & v678;
              let v683 = v680 | v682;
              var v684: u32;
              loop {
                let v685 = atomicCompareExchangeWeak(&NO[(v562 * 4u) >> 2u], v563, v683);
                if v685.exchanged || v685.old_value != v563 {
                  v684 = v685.old_value;
                  break;
                }
              }
              let v686 = v684;
              let v687 = (v686 == v563);
              if v687 {
                break;
              }
              continuing {
                let v688 = p15 + 1u;
                p15 = v688;
              }
            }
            break;
          }
          let v689 = v480 * 4u;
          let v690 = v689 >> 2u;
          let v691 = NU[(v690 * 4u) >> 2u];
          let v692 = (v472 == 0u);
          if v692 {
            let v693 = v475 * 4u;
            let v694 = v693 >> 2u;
            atomicStore(&NO[(v694 * 4u) >> 2u], v691);
            break;
          }
          let v695 = v475 * 4u;
          let v696 = v695 >> 2u;
          let v697 = atomicLoad(&NO[(v696 * 4u) >> 2u]);
          let v698 = (v471 == 0u);
          if v698 {
            let v699 = bitcast<f32>(v697);
            let v700 = bitcast<f32>(v691);
            loop {
              let v701 = (v472 == 1u);
              if v701 {
                let v702 = v699 + v700;
                p14 = v702;
                break;
              }
              let v703 = (v472 == 2u);
              if v703 {
                let v704 = v699 * v700;
                p14 = v704;
                break;
              }
              let v705 = v697 & 2139095040u;
              let v706 = (v705 == 2139095040u);
              if v706 {
                let v707 = v697 & 8388607u;
                let v708 = (v707 != 0u);
                p9 = v708;
              } else {
                p9 = v706;
              }
              if p9 {
                p11 = p9;
              } else {
                let v709 = v691 & 2139095040u;
                let v710 = (v709 == 2139095040u);
                if v710 {
                  let v711 = v691 & 8388607u;
                  let v712 = (v711 != 0u);
                  p10 = v712;
                } else {
                  p10 = v710;
                }
                p11 = p10;
              }
              if p11 {
                p14 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v713 = v697 | v691;
              let v714 = v713 & 2147483647u;
              let v715 = (v714 == 0u);
              if v715 {
                p14 = v699;
                break;
              }
              let v716 = (v472 == 3u);
              if v716 {
                let v717 = (v700 < v699);
                if v717 {
                  p13 = v700;
                } else {
                  p13 = v699;
                }
                p14 = p13;
                break;
              }
              let v718 = (v700 > v699);
              if v718 {
                p12 = v700;
              } else {
                p12 = v699;
              }
              p14 = p12;
              break;
            }
            let v719 = bitcast<u32>(p14);
            atomicStore(&NO[(v696 * 4u) >> 2u], v719);
          } else {
            let v720 = i32(v697);
            let v721 = i32(v691);
            loop {
              let v722 = (v472 == 1u);
              if v722 {
                let v723 = v720 + v721;
                p8 = v723;
                break;
              }
              let v724 = (v472 == 2u);
              if v724 {
                let v725 = v720 * v721;
                p8 = v725;
                break;
              }
              let v726 = (v472 == 3u);
              if v726 {
                let v727 = (v721 < v720);
                if v727 {
                  p7 = v721;
                } else {
                  p7 = v720;
                }
                p8 = p7;
                break;
              }
              let v728 = (v721 > v720);
              if v728 {
                p6 = v721;
              } else {
                p6 = v720;
              }
              p8 = p6;
              break;
            }
            let v729 = u32(p8);
            atomicStore(&NO[(v696 * 4u) >> 2u], v729);
          }
          break;
        }
        break;
      }
      continuing {
        let v730 = p2 + 1u;
        p2 = v730;
      }
    }
    break;
  }
  return;
}
