var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> kErfInv: array<f32, 80>;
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
  var v262: u32;
  var v558: u32;
  let v105 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v105;
  let v106 = a_ScElements_gid;
  let v107 = a_ScElements_tid;
  loop {
    let v108 = sp[2][0];
    let v109 = v106[1];
    let v110 = v109 * v108;
    let v111 = v106[0];
    let v112 = v110 + v111;
    let v113 = v112 * 256u;
    let v114 = v107[0];
    let v115 = v113 + v114;
    let v116 = (v115 == 0u);
    if v116 {
      let v117 = sp[2][1];
      let v118 = (v117 != 0u);
      p1 = v118;
    } else {
      p1 = v116;
    }
    if p1 {
      let v119 = sp[2][1];
      atomicStore(&SS[1], v119);
    }
    let v120 = sp[0][1];
    let v121 = (v115 >= v120);
    if v121 {
      break;
    }
    p2 = v115;
    p3 = 0u;
    p4 = 0u;
    p5 = 5i;
    loop {
      let v122 = (p5 >= 0i);
      if !(v122) {
        break;
      }
      let v123 = u32(p5);
      let v124 = sp[2][2];
      let v125 = (v123 < v124);
      if v125 {
        let v126 = sp[0][0];
        let v127 = (v126 == 1u);
        if v127 {
          p99 = v127;
        } else {
          let v128 = sp[2][3];
          let v129 = (v123 != v128);
          p99 = v129;
        }
        p100 = p99;
      } else {
        p100 = v125;
      }
      if p100 {
        let v130 = sp[((u32(p5)) * 4u + 52u) >> 4u][(((u32(p5)) * 4u + 52u) >> 2u) & 3u];
        let v131 = p2 % v130;
        let v132 = p2 / v130;
        let v133 = sp[2][3];
        let v134 = (v123 != v133);
        if v134 {
          let v135 = sp[((u32(p5)) * 4u + 76u) >> 4u][(((u32(p5)) * 4u + 76u) >> 2u) & 3u];
          let v136 = v131 * v135;
          let v137 = p3 + v136;
          let v138 = sp[((u32(p5)) * 4u + 100u) >> 4u][(((u32(p5)) * 4u + 100u) >> 2u) & 3u];
          let v139 = v131 * v138;
          let v140 = p4 + v139;
          p101 = v137;
          p102 = v140;
        } else {
          p101 = p3;
          p102 = p4;
        }
        p103 = v132;
        p104 = p101;
        p105 = p102;
      } else {
        p103 = p2;
        p104 = p3;
        p105 = p4;
      }
      continuing {
        let v141 = p5 - 1i;
        p2 = p103;
        p3 = p104;
        p4 = p105;
        p5 = v141;
      }
    }
    let v142 = sp[0][0];
    let v143 = (v142 == 1u);
    if v143 {
      loop {
        let v144 = sp[1][0];
        let v145 = sp[1][1];
        let v146 = v145 + v115;
        loop {
          let v147 = (v144 == 8u);
          if v147 {
            let v148 = v146 * 8u;
            let v149 = v148 >> 2u;
            let v150 = SI[(v149 * 4u) >> 2u];
            let v151 = v148 + 4u;
            let v152 = v151 >> 2u;
            let v153 = SI[(v152 * 4u) >> 2u];
            let v154 = i32(v150);
            let v155 = v150 & 2147483648u;
            let v156 = (v155 != 0u);
            if v156 {
              p53 = 4294967295u;
            } else {
              p53 = 0u;
            }
            let v157 = (v153 == p53);
            p54 = v157;
            p55 = v154;
            break;
          }
          let v158 = v146 * 4u;
          let v159 = v158 >> 2u;
          let v160 = SI[(v159 * 4u) >> 2u];
          let v161 = i32(v160);
          p54 = true;
          p55 = v161;
          break;
        }
        let v162 = !p54;
        if v162 {
          p58 = u32();
          p59 = v162;
        } else {
          let v163 = sp[3][0];
          loop {
            let v164 = i32(v163);
            let v165 = (p55 < 0i);
            if v165 {
              let v166 = -v164;
              let v167 = (p55 < v166);
              if v167 {
                p56 = false;
                p57 = 0u;
                break;
              }
              let v168 = p55 + v164;
              let v169 = u32(v168);
              p56 = true;
              p57 = v169;
              break;
            }
            let v170 = (p55 >= v164);
            if v170 {
              p56 = false;
              p57 = 0u;
              break;
            }
            let v171 = u32(p55);
            p56 = true;
            p57 = v171;
            break;
          }
          let v172 = !p56;
          p58 = p57;
          p59 = v172;
        }
        if p59 {
          let v173 = sp[2][1];
          let v174 = (v173 != 0u);
          if v174 {
            let v175 = atomicMin(&SS[0], v115);
          }
          break;
        }
        let v176 = sp[0][2];
        let v177 = sp[0][3];
        let v178 = sp[1][3];
        let v179 = v178 + p3;
        let v180 = sp[2][3];
        let v181 = sp[(v180 * 4u + 76u) >> 4u][((v180 * 4u + 76u) >> 2u) & 3u];
        let v182 = p58 * v181;
        let v183 = v179 + v182;
        let v184 = sp[1][2];
        let v185 = v184 + v115;
        loop {
          let v186 = (v176 == 5u);
          if v186 {
            let v187 = v185 * 8u;
            let v188 = v187 >> 2u;
            let v189 = SU[(v188 * 4u) >> 2u];
            let v190 = v187 + 4u;
            let v191 = v190 >> 2u;
            let v192 = SU[(v191 * 4u) >> 2u];
            let v193 = (v177 == 0u);
            if v193 {
              let v194 = v183 * 8u;
              let v195 = v194 >> 2u;
              atomicStore(&SO[(v195 * 4u) >> 2u], v189);
              let v196 = v194 + 4u;
              let v197 = v196 >> 2u;
              atomicStore(&SO[(v197 * 4u) >> 2u], v192);
              break;
            }
            let v198 = v183 * 8u;
            let v199 = v198 >> 2u;
            let v200 = atomicLoad(&SO[(v199 * 4u) >> 2u]);
            let v201 = v198 + 4u;
            let v202 = v201 >> 2u;
            let v203 = atomicLoad(&SO[(v202 * 4u) >> 2u]);
            loop {
              let v204 = (v177 == 1u);
              if v204 {
                let v205 = v200 + v189;
                let v206 = v203 + v192;
                let v207 = (v205 < v200);
                if v207 {
                  p96 = 1u;
                } else {
                  p96 = 0u;
                }
                let v208 = v206 + p96;
                p97 = v205;
                p98 = v208;
                break;
              }
              let v209 = (v177 == 2u);
              if v209 {
                let v210 = v200 & 65535u;
                let v211 = v200 >> 16u;
                let v212 = v189 & 65535u;
                let v213 = v189 >> 16u;
                let v214 = v210 * v212;
                let v215 = v210 * v213;
                let v216 = v211 * v212;
                let v217 = v211 * v213;
                let v218 = v214 >> 16u;
                let v219 = v215 & 65535u;
                let v220 = v218 + v219;
                let v221 = v216 & 65535u;
                let v222 = v220 + v221;
                let v223 = v214 & 65535u;
                let v224 = v222 << 16u;
                let v225 = v223 | v224;
                let v226 = v215 >> 16u;
                let v227 = v217 + v226;
                let v228 = v216 >> 16u;
                let v229 = v227 + v228;
                let v230 = v222 >> 16u;
                let v231 = v229 + v230;
                let v232 = v200 * v192;
                let v233 = v203 * v189;
                let v234 = v232 + v233;
                let v235 = v231 + v234;
                p97 = v225;
                p98 = v235;
                break;
              }
              let v236 = (v177 == 3u);
              if v236 {
                loop {
                  let v237 = v192 & 2147483648u;
                  let v238 = (v237 != 0u);
                  let v239 = v203 & 2147483648u;
                  let v240 = (v239 != 0u);
                  let v241 = (v238 != v240);
                  if v241 {
                    p93 = v238;
                    break;
                  }
                  let v242 = (v192 < v203);
                  if v242 {
                    p92 = v242;
                  } else {
                    let v243 = (v192 == v203);
                    if v243 {
                      let v244 = (v189 < v200);
                      p91 = v244;
                    } else {
                      p91 = v243;
                    }
                    p92 = p91;
                  }
                  p93 = p92;
                  break;
                }
                if p93 {
                  p94 = v189;
                  p95 = v192;
                } else {
                  p94 = v200;
                  p95 = v203;
                }
                p97 = p94;
                p98 = p95;
                break;
              }
              loop {
                let v245 = v203 & 2147483648u;
                let v246 = (v245 != 0u);
                let v247 = v192 & 2147483648u;
                let v248 = (v247 != 0u);
                let v249 = (v246 != v248);
                if v249 {
                  p88 = v246;
                  break;
                }
                let v250 = (v203 < v192);
                if v250 {
                  p87 = v250;
                } else {
                  let v251 = (v203 == v192);
                  if v251 {
                    let v252 = (v200 < v189);
                    p86 = v252;
                  } else {
                    p86 = v251;
                  }
                  p87 = p86;
                }
                p88 = p87;
                break;
              }
              if p88 {
                p89 = v189;
                p90 = v192;
              } else {
                p89 = v200;
                p90 = v203;
              }
              p97 = p89;
              p98 = p90;
              break;
            }
            atomicStore(&SO[(v199 * 4u) >> 2u], p97);
            atomicStore(&SO[(v202 * 4u) >> 2u], p98);
            break;
          }
          let v253 = (v176 == 1u);
          if v253 {
            loop {
              let v254 = v185 >> 1u;
              let v255 = v254 * 4u;
              let v256 = v255 >> 2u;
              let v257 = SU[(v256 * 4u) >> 2u];
              let v258 = v185 & 1u;
              let v259 = v258 * 16u;
              let v260 = v259 & 31u;
              let v261 = v257 >> v260;
              v262 = v261 & 65535u;
              break;
            }
            let v263 = v183 & 1u;
            let v264 = v183 >> 1u;
            let v265 = v264 * 4u;
            p69 = 0u;
            loop {
              let v266 = (p69 < 1000000u);
              if !(v266) {
                break;
              }
              let v267 = v265 >> 2u;
              let v268 = atomicLoad(&SO[(v267 * 4u) >> 2u]);
              let v269 = v263 * 16u;
              let v270 = v269 & 31u;
              let v271 = v268 >> v270;
              let v272 = v271 & 65535u;
              let v273 = (v177 != 0u);
              if v273 {
                loop {
                  let v274 = v272 & 32768u;
                  let v275 = v274 << 16u;
                  let v276 = v272 >> 10u;
                  let v277 = v276 & 31u;
                  let v278 = v272 & 1023u;
                  let v279 = (v277 == 31u);
                  if v279 {
                    let v280 = v275 | 2139095040u;
                    let v281 = v278 << 13u;
                    let v282 = v280 | v281;
                    let v283 = bitcast<f32>(v282);
                    p70 = v283;
                    break;
                  }
                  let v284 = (v277 == 0u);
                  if v284 {
                    let v285 = (v278 == 0u);
                    if v285 {
                      let v286 = bitcast<f32>(v275);
                      p70 = v286;
                      break;
                    }
                    let v287 = f32(v278);
                    let v288 = v287 * 5.9604645E-8f;
                    let v289 = bitcast<u32>(v288);
                    let v290 = v289 | v275;
                    let v291 = bitcast<f32>(v290);
                    p70 = v291;
                    break;
                  }
                  let v292 = v277 + 112u;
                  let v293 = v292 << 23u;
                  let v294 = v275 | v293;
                  let v295 = v278 << 13u;
                  let v296 = v294 | v295;
                  let v297 = bitcast<f32>(v296);
                  p70 = v297;
                  break;
                }
                loop {
                  let v298 = v262 & 32768u;
                  let v299 = v298 << 16u;
                  let v300 = v262 >> 10u;
                  let v301 = v300 & 31u;
                  let v302 = v262 & 1023u;
                  let v303 = (v301 == 31u);
                  if v303 {
                    let v304 = v299 | 2139095040u;
                    let v305 = v302 << 13u;
                    let v306 = v304 | v305;
                    let v307 = bitcast<f32>(v306);
                    p71 = v307;
                    break;
                  }
                  let v308 = (v301 == 0u);
                  if v308 {
                    let v309 = (v302 == 0u);
                    if v309 {
                      let v310 = bitcast<f32>(v299);
                      p71 = v310;
                      break;
                    }
                    let v311 = f32(v302);
                    let v312 = v311 * 5.9604645E-8f;
                    let v313 = bitcast<u32>(v312);
                    let v314 = v313 | v299;
                    let v315 = bitcast<f32>(v314);
                    p71 = v315;
                    break;
                  }
                  let v316 = v301 + 112u;
                  let v317 = v316 << 23u;
                  let v318 = v299 | v317;
                  let v319 = v302 << 13u;
                  let v320 = v318 | v319;
                  let v321 = bitcast<f32>(v320);
                  p71 = v321;
                  break;
                }
                loop {
                  let v322 = (v177 == 1u);
                  if v322 {
                    let v323 = p70 + p71;
                    p77 = v323;
                    break;
                  }
                  let v324 = (v177 == 2u);
                  if v324 {
                    let v325 = p70 * p71;
                    p77 = v325;
                    break;
                  }
                  let v326 = bitcast<u32>(p70);
                  let v327 = v326 & 2139095040u;
                  let v328 = (v327 == 2139095040u);
                  if v328 {
                    let v329 = v326 & 8388607u;
                    let v330 = (v329 != 0u);
                    p72 = v330;
                  } else {
                    p72 = v328;
                  }
                  if p72 {
                    p74 = p72;
                  } else {
                    let v331 = bitcast<u32>(p71);
                    let v332 = v331 & 2139095040u;
                    let v333 = (v332 == 2139095040u);
                    if v333 {
                      let v334 = v331 & 8388607u;
                      let v335 = (v334 != 0u);
                      p73 = v335;
                    } else {
                      p73 = v333;
                    }
                    p74 = p73;
                  }
                  if p74 {
                    p77 = bitcast<f32>(const_bits_7fc00000);
                    break;
                  }
                  let v336 = bitcast<u32>(p71);
                  let v337 = v326 | v336;
                  let v338 = v337 & 2147483647u;
                  let v339 = (v338 == 0u);
                  if v339 {
                    p77 = p70;
                    break;
                  }
                  let v340 = (v177 == 3u);
                  if v340 {
                    let v341 = (p71 < p70);
                    if v341 {
                      p76 = p71;
                    } else {
                      p76 = p70;
                    }
                    p77 = p76;
                    break;
                  }
                  let v342 = (p71 > p70);
                  if v342 {
                    p75 = p71;
                  } else {
                    p75 = p70;
                  }
                  p77 = p75;
                  break;
                }
                loop {
                  let v343 = bitcast<u32>(p77);
                  let v344 = v343 >> 16u;
                  let v345 = v344 & 32768u;
                  let v346 = v343 & 2147483647u;
                  let v347 = (v346 > 2139095040u);
                  if v347 {
                    let v348 = v345 | 32256u;
                    p84 = v348;
                    break;
                  }
                  let v349 = (v346 >= 1199566848u);
                  if v349 {
                    let v350 = v345 | 31744u;
                    p84 = v350;
                    break;
                  }
                  let v351 = (v346 < 855638017u);
                  if v351 {
                    p84 = v345;
                    break;
                  }
                  let v352 = v346 >> 23u;
                  let v353 = (v352 < 113u);
                  if v353 {
                    let v354 = v346 & 8388607u;
                    let v355 = v354 | 8388608u;
                    let v356 = 126u - v352;
                    let v357 = v356 & 31u;
                    let v358 = v355 >> v357;
                    let v359 = 1u << v357;
                    let v360 = v359 - 1u;
                    let v361 = v355 & v360;
                    let v362 = v356 - 1u;
                    let v363 = v362 & 31u;
                    let v364 = 1u << v363;
                    let v365 = (v361 > v364);
                    if v365 {
                      p82 = v365;
                    } else {
                      let v366 = (v361 == v364);
                      if v366 {
                        let v367 = v358 & 1u;
                        let v368 = (v367 != 0u);
                        p81 = v368;
                      } else {
                        p81 = v366;
                      }
                      p82 = p81;
                    }
                    if p82 {
                      let v369 = v358 + 1u;
                      p83 = v369;
                    } else {
                      p83 = v358;
                    }
                    let v370 = v345 | p83;
                    p84 = v370;
                    break;
                  }
                  let v371 = v346 & 8388607u;
                  let v372 = v352 - 112u;
                  let v373 = v372 << 10u;
                  let v374 = v371 >> 13u;
                  let v375 = v373 | v374;
                  let v376 = v371 & 8191u;
                  let v377 = (v376 > 4096u);
                  if v377 {
                    p79 = v377;
                  } else {
                    let v378 = (v376 == 4096u);
                    if v378 {
                      let v379 = v375 & 1u;
                      let v380 = (v379 != 0u);
                      p78 = v380;
                    } else {
                      p78 = v378;
                    }
                    p79 = p78;
                  }
                  if p79 {
                    let v381 = v375 + 1u;
                    p80 = v381;
                  } else {
                    p80 = v375;
                  }
                  let v382 = v345 | p80;
                  p84 = v382;
                  break;
                }
                p85 = p84;
              } else {
                p85 = v262;
              }
              let v383 = 65535u << v270;
              let v384 = ~v383;
              let v385 = v268 & v384;
              let v386 = p85 << v270;
              let v387 = v386 & v383;
              let v388 = v385 | v387;
              var v389: u32;
              loop {
                let v390 = atomicCompareExchangeWeak(&SO[(v267 * 4u) >> 2u], v268, v388);
                if v390.exchanged || v390.old_value != v268 {
                  v389 = v390.old_value;
                  break;
                }
              }
              let v391 = v389;
              let v392 = (v391 == v268);
              if v392 {
                break;
              }
              continuing {
                let v393 = p69 + 1u;
                p69 = v393;
              }
            }
            break;
          }
          let v394 = v185 * 4u;
          let v395 = v394 >> 2u;
          let v396 = SU[(v395 * 4u) >> 2u];
          let v397 = (v177 == 0u);
          if v397 {
            let v398 = v183 * 4u;
            let v399 = v398 >> 2u;
            atomicStore(&SO[(v399 * 4u) >> 2u], v396);
            break;
          }
          let v400 = v183 * 4u;
          let v401 = v400 >> 2u;
          let v402 = atomicLoad(&SO[(v401 * 4u) >> 2u]);
          let v403 = (v176 == 0u);
          if v403 {
            let v404 = bitcast<f32>(v402);
            let v405 = bitcast<f32>(v396);
            loop {
              let v406 = (v177 == 1u);
              if v406 {
                let v407 = v404 + v405;
                p68 = v407;
                break;
              }
              let v408 = (v177 == 2u);
              if v408 {
                let v409 = v404 * v405;
                p68 = v409;
                break;
              }
              let v410 = v402 & 2139095040u;
              let v411 = (v410 == 2139095040u);
              if v411 {
                let v412 = v402 & 8388607u;
                let v413 = (v412 != 0u);
                p63 = v413;
              } else {
                p63 = v411;
              }
              if p63 {
                p65 = p63;
              } else {
                let v414 = v396 & 2139095040u;
                let v415 = (v414 == 2139095040u);
                if v415 {
                  let v416 = v396 & 8388607u;
                  let v417 = (v416 != 0u);
                  p64 = v417;
                } else {
                  p64 = v415;
                }
                p65 = p64;
              }
              if p65 {
                p68 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v418 = v402 | v396;
              let v419 = v418 & 2147483647u;
              let v420 = (v419 == 0u);
              if v420 {
                p68 = v404;
                break;
              }
              let v421 = (v177 == 3u);
              if v421 {
                let v422 = (v405 < v404);
                if v422 {
                  p67 = v405;
                } else {
                  p67 = v404;
                }
                p68 = p67;
                break;
              }
              let v423 = (v405 > v404);
              if v423 {
                p66 = v405;
              } else {
                p66 = v404;
              }
              p68 = p66;
              break;
            }
            let v424 = bitcast<u32>(p68);
            atomicStore(&SO[(v401 * 4u) >> 2u], v424);
          } else {
            let v425 = i32(v402);
            let v426 = i32(v396);
            loop {
              let v427 = (v177 == 1u);
              if v427 {
                let v428 = v425 + v426;
                p62 = v428;
                break;
              }
              let v429 = (v177 == 2u);
              if v429 {
                let v430 = v425 * v426;
                p62 = v430;
                break;
              }
              let v431 = (v177 == 3u);
              if v431 {
                let v432 = (v426 < v425);
                if v432 {
                  p61 = v426;
                } else {
                  p61 = v425;
                }
                p62 = p61;
                break;
              }
              let v433 = (v426 > v425);
              if v433 {
                p60 = v426;
              } else {
                p60 = v425;
              }
              p62 = p60;
              break;
            }
            let v434 = u32(p62);
            atomicStore(&SO[(v401 * 4u) >> 2u], v434);
          }
          break;
        }
        break;
      }
      break;
    }
    let v435 = sp[2][3];
    let v436 = sp[(v435 * 4u + 52u) >> 4u][((v435 * 4u + 52u) >> 2u) & 3u];
    let v437 = sp[(v435 * 4u + 100u) >> 4u][((v435 * 4u + 100u) >> 2u) & 3u];
    p6 = 0u;
    loop {
      let v438 = (p6 < v436);
      if !(v438) {
        break;
      }
      let v439 = p6 * v437;
      let v440 = p4 + v439;
      loop {
        let v441 = sp[1][0];
        let v442 = sp[1][1];
        let v443 = v442 + v440;
        loop {
          let v444 = (v441 == 8u);
          if v444 {
            let v445 = v443 * 8u;
            let v446 = v445 >> 2u;
            let v447 = SI[(v446 * 4u) >> 2u];
            let v448 = v445 + 4u;
            let v449 = v448 >> 2u;
            let v450 = SI[(v449 * 4u) >> 2u];
            let v451 = i32(v447);
            let v452 = v447 & 2147483648u;
            let v453 = (v452 != 0u);
            if v453 {
              p7 = 4294967295u;
            } else {
              p7 = 0u;
            }
            let v454 = (v450 == p7);
            p8 = v454;
            p9 = v451;
            break;
          }
          let v455 = v443 * 4u;
          let v456 = v455 >> 2u;
          let v457 = SI[(v456 * 4u) >> 2u];
          let v458 = i32(v457);
          p8 = true;
          p9 = v458;
          break;
        }
        let v459 = !p8;
        if v459 {
          p12 = u32();
          p13 = v459;
        } else {
          let v460 = sp[3][0];
          loop {
            let v461 = i32(v460);
            let v462 = (p9 < 0i);
            if v462 {
              let v463 = -v461;
              let v464 = (p9 < v463);
              if v464 {
                p10 = false;
                p11 = 0u;
                break;
              }
              let v465 = p9 + v461;
              let v466 = u32(v465);
              p10 = true;
              p11 = v466;
              break;
            }
            let v467 = (p9 >= v461);
            if v467 {
              p10 = false;
              p11 = 0u;
              break;
            }
            let v468 = u32(p9);
            p10 = true;
            p11 = v468;
            break;
          }
          let v469 = !p10;
          p12 = p11;
          p13 = v469;
        }
        if p13 {
          let v470 = sp[2][1];
          let v471 = (v470 != 0u);
          if v471 {
            let v472 = atomicMin(&SS[0], v440);
          }
          break;
        }
        let v473 = sp[0][2];
        let v474 = sp[0][3];
        let v475 = sp[1][3];
        let v476 = v475 + p3;
        let v477 = sp[(v435 * 4u + 76u) >> 4u][((v435 * 4u + 76u) >> 2u) & 3u];
        let v478 = p12 * v477;
        let v479 = v476 + v478;
        let v480 = sp[1][2];
        let v481 = v480 + v440;
        loop {
          let v482 = (v473 == 5u);
          if v482 {
            let v483 = v481 * 8u;
            let v484 = v483 >> 2u;
            let v485 = SU[(v484 * 4u) >> 2u];
            let v486 = v483 + 4u;
            let v487 = v486 >> 2u;
            let v488 = SU[(v487 * 4u) >> 2u];
            let v489 = (v474 == 0u);
            if v489 {
              let v490 = v479 * 8u;
              let v491 = v490 >> 2u;
              atomicStore(&SO[(v491 * 4u) >> 2u], v485);
              let v492 = v490 + 4u;
              let v493 = v492 >> 2u;
              atomicStore(&SO[(v493 * 4u) >> 2u], v488);
              break;
            }
            let v494 = v479 * 8u;
            let v495 = v494 >> 2u;
            let v496 = atomicLoad(&SO[(v495 * 4u) >> 2u]);
            let v497 = v494 + 4u;
            let v498 = v497 >> 2u;
            let v499 = atomicLoad(&SO[(v498 * 4u) >> 2u]);
            loop {
              let v500 = (v474 == 1u);
              if v500 {
                let v501 = v496 + v485;
                let v502 = v499 + v488;
                let v503 = (v501 < v496);
                if v503 {
                  p50 = 1u;
                } else {
                  p50 = 0u;
                }
                let v504 = v502 + p50;
                p51 = v501;
                p52 = v504;
                break;
              }
              let v505 = (v474 == 2u);
              if v505 {
                let v506 = v496 & 65535u;
                let v507 = v496 >> 16u;
                let v508 = v485 & 65535u;
                let v509 = v485 >> 16u;
                let v510 = v506 * v508;
                let v511 = v506 * v509;
                let v512 = v507 * v508;
                let v513 = v507 * v509;
                let v514 = v510 >> 16u;
                let v515 = v511 & 65535u;
                let v516 = v514 + v515;
                let v517 = v512 & 65535u;
                let v518 = v516 + v517;
                let v519 = v510 & 65535u;
                let v520 = v518 << 16u;
                let v521 = v519 | v520;
                let v522 = v511 >> 16u;
                let v523 = v513 + v522;
                let v524 = v512 >> 16u;
                let v525 = v523 + v524;
                let v526 = v518 >> 16u;
                let v527 = v525 + v526;
                let v528 = v496 * v488;
                let v529 = v499 * v485;
                let v530 = v528 + v529;
                let v531 = v527 + v530;
                p51 = v521;
                p52 = v531;
                break;
              }
              let v532 = (v474 == 3u);
              if v532 {
                loop {
                  let v533 = v488 & 2147483648u;
                  let v534 = (v533 != 0u);
                  let v535 = v499 & 2147483648u;
                  let v536 = (v535 != 0u);
                  let v537 = (v534 != v536);
                  if v537 {
                    p47 = v534;
                    break;
                  }
                  let v538 = (v488 < v499);
                  if v538 {
                    p46 = v538;
                  } else {
                    let v539 = (v488 == v499);
                    if v539 {
                      let v540 = (v485 < v496);
                      p45 = v540;
                    } else {
                      p45 = v539;
                    }
                    p46 = p45;
                  }
                  p47 = p46;
                  break;
                }
                if p47 {
                  p48 = v485;
                  p49 = v488;
                } else {
                  p48 = v496;
                  p49 = v499;
                }
                p51 = p48;
                p52 = p49;
                break;
              }
              loop {
                let v541 = v499 & 2147483648u;
                let v542 = (v541 != 0u);
                let v543 = v488 & 2147483648u;
                let v544 = (v543 != 0u);
                let v545 = (v542 != v544);
                if v545 {
                  p42 = v542;
                  break;
                }
                let v546 = (v499 < v488);
                if v546 {
                  p41 = v546;
                } else {
                  let v547 = (v499 == v488);
                  if v547 {
                    let v548 = (v496 < v485);
                    p40 = v548;
                  } else {
                    p40 = v547;
                  }
                  p41 = p40;
                }
                p42 = p41;
                break;
              }
              if p42 {
                p43 = v485;
                p44 = v488;
              } else {
                p43 = v496;
                p44 = v499;
              }
              p51 = p43;
              p52 = p44;
              break;
            }
            atomicStore(&SO[(v495 * 4u) >> 2u], p51);
            atomicStore(&SO[(v498 * 4u) >> 2u], p52);
            break;
          }
          let v549 = (v473 == 1u);
          if v549 {
            loop {
              let v550 = v481 >> 1u;
              let v551 = v550 * 4u;
              let v552 = v551 >> 2u;
              let v553 = SU[(v552 * 4u) >> 2u];
              let v554 = v481 & 1u;
              let v555 = v554 * 16u;
              let v556 = v555 & 31u;
              let v557 = v553 >> v556;
              v558 = v557 & 65535u;
              break;
            }
            let v559 = v479 & 1u;
            let v560 = v479 >> 1u;
            let v561 = v560 * 4u;
            p23 = 0u;
            loop {
              let v562 = (p23 < 1000000u);
              if !(v562) {
                break;
              }
              let v563 = v561 >> 2u;
              let v564 = atomicLoad(&SO[(v563 * 4u) >> 2u]);
              let v565 = v559 * 16u;
              let v566 = v565 & 31u;
              let v567 = v564 >> v566;
              let v568 = v567 & 65535u;
              let v569 = (v474 != 0u);
              if v569 {
                loop {
                  let v570 = v568 & 32768u;
                  let v571 = v570 << 16u;
                  let v572 = v568 >> 10u;
                  let v573 = v572 & 31u;
                  let v574 = v568 & 1023u;
                  let v575 = (v573 == 31u);
                  if v575 {
                    let v576 = v571 | 2139095040u;
                    let v577 = v574 << 13u;
                    let v578 = v576 | v577;
                    let v579 = bitcast<f32>(v578);
                    p24 = v579;
                    break;
                  }
                  let v580 = (v573 == 0u);
                  if v580 {
                    let v581 = (v574 == 0u);
                    if v581 {
                      let v582 = bitcast<f32>(v571);
                      p24 = v582;
                      break;
                    }
                    let v583 = f32(v574);
                    let v584 = v583 * 5.9604645E-8f;
                    let v585 = bitcast<u32>(v584);
                    let v586 = v585 | v571;
                    let v587 = bitcast<f32>(v586);
                    p24 = v587;
                    break;
                  }
                  let v588 = v573 + 112u;
                  let v589 = v588 << 23u;
                  let v590 = v571 | v589;
                  let v591 = v574 << 13u;
                  let v592 = v590 | v591;
                  let v593 = bitcast<f32>(v592);
                  p24 = v593;
                  break;
                }
                loop {
                  let v594 = v558 & 32768u;
                  let v595 = v594 << 16u;
                  let v596 = v558 >> 10u;
                  let v597 = v596 & 31u;
                  let v598 = v558 & 1023u;
                  let v599 = (v597 == 31u);
                  if v599 {
                    let v600 = v595 | 2139095040u;
                    let v601 = v598 << 13u;
                    let v602 = v600 | v601;
                    let v603 = bitcast<f32>(v602);
                    p25 = v603;
                    break;
                  }
                  let v604 = (v597 == 0u);
                  if v604 {
                    let v605 = (v598 == 0u);
                    if v605 {
                      let v606 = bitcast<f32>(v595);
                      p25 = v606;
                      break;
                    }
                    let v607 = f32(v598);
                    let v608 = v607 * 5.9604645E-8f;
                    let v609 = bitcast<u32>(v608);
                    let v610 = v609 | v595;
                    let v611 = bitcast<f32>(v610);
                    p25 = v611;
                    break;
                  }
                  let v612 = v597 + 112u;
                  let v613 = v612 << 23u;
                  let v614 = v595 | v613;
                  let v615 = v598 << 13u;
                  let v616 = v614 | v615;
                  let v617 = bitcast<f32>(v616);
                  p25 = v617;
                  break;
                }
                loop {
                  let v618 = (v474 == 1u);
                  if v618 {
                    let v619 = p24 + p25;
                    p31 = v619;
                    break;
                  }
                  let v620 = (v474 == 2u);
                  if v620 {
                    let v621 = p24 * p25;
                    p31 = v621;
                    break;
                  }
                  let v622 = bitcast<u32>(p24);
                  let v623 = v622 & 2139095040u;
                  let v624 = (v623 == 2139095040u);
                  if v624 {
                    let v625 = v622 & 8388607u;
                    let v626 = (v625 != 0u);
                    p26 = v626;
                  } else {
                    p26 = v624;
                  }
                  if p26 {
                    p28 = p26;
                  } else {
                    let v627 = bitcast<u32>(p25);
                    let v628 = v627 & 2139095040u;
                    let v629 = (v628 == 2139095040u);
                    if v629 {
                      let v630 = v627 & 8388607u;
                      let v631 = (v630 != 0u);
                      p27 = v631;
                    } else {
                      p27 = v629;
                    }
                    p28 = p27;
                  }
                  if p28 {
                    p31 = bitcast<f32>(const_bits_7fc00000);
                    break;
                  }
                  let v632 = bitcast<u32>(p25);
                  let v633 = v622 | v632;
                  let v634 = v633 & 2147483647u;
                  let v635 = (v634 == 0u);
                  if v635 {
                    p31 = p24;
                    break;
                  }
                  let v636 = (v474 == 3u);
                  if v636 {
                    let v637 = (p25 < p24);
                    if v637 {
                      p30 = p25;
                    } else {
                      p30 = p24;
                    }
                    p31 = p30;
                    break;
                  }
                  let v638 = (p25 > p24);
                  if v638 {
                    p29 = p25;
                  } else {
                    p29 = p24;
                  }
                  p31 = p29;
                  break;
                }
                loop {
                  let v639 = bitcast<u32>(p31);
                  let v640 = v639 >> 16u;
                  let v641 = v640 & 32768u;
                  let v642 = v639 & 2147483647u;
                  let v643 = (v642 > 2139095040u);
                  if v643 {
                    let v644 = v641 | 32256u;
                    p38 = v644;
                    break;
                  }
                  let v645 = (v642 >= 1199566848u);
                  if v645 {
                    let v646 = v641 | 31744u;
                    p38 = v646;
                    break;
                  }
                  let v647 = (v642 < 855638017u);
                  if v647 {
                    p38 = v641;
                    break;
                  }
                  let v648 = v642 >> 23u;
                  let v649 = (v648 < 113u);
                  if v649 {
                    let v650 = v642 & 8388607u;
                    let v651 = v650 | 8388608u;
                    let v652 = 126u - v648;
                    let v653 = v652 & 31u;
                    let v654 = v651 >> v653;
                    let v655 = 1u << v653;
                    let v656 = v655 - 1u;
                    let v657 = v651 & v656;
                    let v658 = v652 - 1u;
                    let v659 = v658 & 31u;
                    let v660 = 1u << v659;
                    let v661 = (v657 > v660);
                    if v661 {
                      p36 = v661;
                    } else {
                      let v662 = (v657 == v660);
                      if v662 {
                        let v663 = v654 & 1u;
                        let v664 = (v663 != 0u);
                        p35 = v664;
                      } else {
                        p35 = v662;
                      }
                      p36 = p35;
                    }
                    if p36 {
                      let v665 = v654 + 1u;
                      p37 = v665;
                    } else {
                      p37 = v654;
                    }
                    let v666 = v641 | p37;
                    p38 = v666;
                    break;
                  }
                  let v667 = v642 & 8388607u;
                  let v668 = v648 - 112u;
                  let v669 = v668 << 10u;
                  let v670 = v667 >> 13u;
                  let v671 = v669 | v670;
                  let v672 = v667 & 8191u;
                  let v673 = (v672 > 4096u);
                  if v673 {
                    p33 = v673;
                  } else {
                    let v674 = (v672 == 4096u);
                    if v674 {
                      let v675 = v671 & 1u;
                      let v676 = (v675 != 0u);
                      p32 = v676;
                    } else {
                      p32 = v674;
                    }
                    p33 = p32;
                  }
                  if p33 {
                    let v677 = v671 + 1u;
                    p34 = v677;
                  } else {
                    p34 = v671;
                  }
                  let v678 = v641 | p34;
                  p38 = v678;
                  break;
                }
                p39 = p38;
              } else {
                p39 = v558;
              }
              let v679 = 65535u << v566;
              let v680 = ~v679;
              let v681 = v564 & v680;
              let v682 = p39 << v566;
              let v683 = v682 & v679;
              let v684 = v681 | v683;
              var v685: u32;
              loop {
                let v686 = atomicCompareExchangeWeak(&SO[(v563 * 4u) >> 2u], v564, v684);
                if v686.exchanged || v686.old_value != v564 {
                  v685 = v686.old_value;
                  break;
                }
              }
              let v687 = v685;
              let v688 = (v687 == v564);
              if v688 {
                break;
              }
              continuing {
                let v689 = p23 + 1u;
                p23 = v689;
              }
            }
            break;
          }
          let v690 = v481 * 4u;
          let v691 = v690 >> 2u;
          let v692 = SU[(v691 * 4u) >> 2u];
          let v693 = (v474 == 0u);
          if v693 {
            let v694 = v479 * 4u;
            let v695 = v694 >> 2u;
            atomicStore(&SO[(v695 * 4u) >> 2u], v692);
            break;
          }
          let v696 = v479 * 4u;
          let v697 = v696 >> 2u;
          let v698 = atomicLoad(&SO[(v697 * 4u) >> 2u]);
          let v699 = (v473 == 0u);
          if v699 {
            let v700 = bitcast<f32>(v698);
            let v701 = bitcast<f32>(v692);
            loop {
              let v702 = (v474 == 1u);
              if v702 {
                let v703 = v700 + v701;
                p22 = v703;
                break;
              }
              let v704 = (v474 == 2u);
              if v704 {
                let v705 = v700 * v701;
                p22 = v705;
                break;
              }
              let v706 = v698 & 2139095040u;
              let v707 = (v706 == 2139095040u);
              if v707 {
                let v708 = v698 & 8388607u;
                let v709 = (v708 != 0u);
                p17 = v709;
              } else {
                p17 = v707;
              }
              if p17 {
                p19 = p17;
              } else {
                let v710 = v692 & 2139095040u;
                let v711 = (v710 == 2139095040u);
                if v711 {
                  let v712 = v692 & 8388607u;
                  let v713 = (v712 != 0u);
                  p18 = v713;
                } else {
                  p18 = v711;
                }
                p19 = p18;
              }
              if p19 {
                p22 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v714 = v698 | v692;
              let v715 = v714 & 2147483647u;
              let v716 = (v715 == 0u);
              if v716 {
                p22 = v700;
                break;
              }
              let v717 = (v474 == 3u);
              if v717 {
                let v718 = (v701 < v700);
                if v718 {
                  p21 = v701;
                } else {
                  p21 = v700;
                }
                p22 = p21;
                break;
              }
              let v719 = (v701 > v700);
              if v719 {
                p20 = v701;
              } else {
                p20 = v700;
              }
              p22 = p20;
              break;
            }
            let v720 = bitcast<u32>(p22);
            atomicStore(&SO[(v697 * 4u) >> 2u], v720);
          } else {
            let v721 = i32(v698);
            let v722 = i32(v692);
            loop {
              let v723 = (v474 == 1u);
              if v723 {
                let v724 = v721 + v722;
                p16 = v724;
                break;
              }
              let v725 = (v474 == 2u);
              if v725 {
                let v726 = v721 * v722;
                p16 = v726;
                break;
              }
              let v727 = (v474 == 3u);
              if v727 {
                let v728 = (v722 < v721);
                if v728 {
                  p15 = v722;
                } else {
                  p15 = v721;
                }
                p16 = p15;
                break;
              }
              let v729 = (v722 > v721);
              if v729 {
                p14 = v722;
              } else {
                p14 = v721;
              }
              p16 = p14;
              break;
            }
            let v730 = u32(p16);
            atomicStore(&SO[(v697 * 4u) >> 2u], v730);
          }
          break;
        }
        break;
      }
      continuing {
        let v731 = p6 + 1u;
        p6 = v731;
      }
    }
    break;
  }
  return;
}
