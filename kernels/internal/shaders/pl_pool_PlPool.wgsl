var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> kErfInv: array<f32, 80>;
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
  var v181: bool;
  var v249: u32;
  var v340: bool;
  var v408: u32;
  var v466: u32;
  let v101 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v101;
  let v102 = a_PlPool_gid;
  let v103 = a_PlPool_tid;
  loop {
    let v104 = pp[0][3];
    let v105 = v102[1];
    let v106 = v105 * v104;
    let v107 = v102[0];
    let v108 = v106 + v107;
    let v109 = v108 * 256u;
    let v110 = v103[0];
    let v111 = v109 + v110;
    let v112 = pp[0][1];
    let v113 = (v112 == 0u);
    if v113 {
      let v114 = pp[0][0];
      let v115 = (v111 >= v114);
      if v115 {
        break;
      }
      let v116 = pp[5][0];
      let v117 = v116 + v111;
      let v118 = v117 * 4u;
      let v119 = v118 >> 2u;
      loop {
        let v120 = pp[4][2];
        let v121 = v111 % v120;
        let v122 = v111 / v120;
        let v123 = pp[4][1];
        let v124 = v122 % v123;
        let v125 = v122 / v123;
        let v126 = pp[4][3];
        let v127 = pp[1][1];
        let v128 = v125 * v127;
        let v129 = pp[1][2];
        let v130 = v128 * v129;
        let v131 = v126 + v130;
        let v132 = pp[2][1];
        let v133 = v124 * v132;
        let v134 = i32(v133);
        let v135 = pp[3][1];
        let v136 = i32(v135);
        let v137 = v134 - v136;
        let v138 = pp[2][2];
        let v139 = v121 * v138;
        let v140 = i32(v139);
        let v141 = pp[3][2];
        let v142 = i32(v141);
        let v143 = v140 - v142;
        p57 = -3.4028234663852885981170418348451692544e38f;
        p58 = false;
        p59 = true;
        p60 = 0.0f;
        p61 = 0u;
        p62 = 0u;
        p63 = 0u;
        loop {
          let v144 = pp[1][3];
          let v145 = (p63 < v144);
          if !(v145) {
            break;
          }
          let v146 = pp[2][3];
          let v147 = p63 * v146;
          let v148 = i32(v147);
          let v149 = v137 + v148;
          let v150 = -v136;
          let v151 = (v149 >= v150);
          if v151 {
            let v152 = pp[3][3];
            let v153 = v127 + v152;
            let v154 = i32(v153);
            let v155 = (v149 < v154);
            p66 = v155;
          } else {
            p66 = v151;
          }
          let v156 = (v149 >= 0i);
          if v156 {
            let v157 = i32(v127);
            let v158 = (v149 < v157);
            p67 = v158;
          } else {
            p67 = v156;
          }
          p68 = p57;
          p69 = p58;
          p70 = p59;
          p71 = p60;
          p72 = p61;
          p73 = p62;
          p74 = 0u;
          loop {
            let v159 = pp[2][0];
            let v160 = (p74 < v159);
            if !(v160) {
              break;
            }
            let v161 = pp[3][0];
            let v162 = p74 * v161;
            let v163 = i32(v162);
            let v164 = v143 + v163;
            if p66 {
              let v165 = -v142;
              let v166 = (v164 >= v165);
              p75 = v166;
            } else {
              p75 = p66;
            }
            if p75 {
              let v167 = pp[4][0];
              let v168 = v129 + v167;
              let v169 = i32(v168);
              let v170 = (v164 < v169);
              p76 = v170;
            } else {
              p76 = p75;
            }
            if p76 {
              let v171 = p73 + 1u;
              p77 = v171;
            } else {
              p77 = p73;
            }
            let v172 = !p67;
            if v172 {
              p78 = v172;
            } else {
              let v173 = (v164 < 0i);
              p78 = v173;
            }
            if p78 {
              p79 = p78;
            } else {
              let v174 = i32(v129);
              let v175 = (v164 >= v174);
              p79 = v175;
            }
            if p79 {
              p96 = p68;
              p97 = p69;
              p98 = p70;
              p99 = p71;
              p100 = p72;
              continue;
            }
            let v176 = u32(v149);
            let v177 = v176 * v129;
            let v178 = v131 + v177;
            let v179 = u32(v164);
            let v180 = v178 + v179;
            loop {
              v181 = (v112 == 1u);
              if v181 {
                p80 = v181;
              } else {
                let v182 = (v112 == 2u);
                p80 = v182;
              }
              if p80 {
                p82 = 2u;
                break;
              }
              let v183 = (v112 == 6u);
              if v183 {
                p81 = v183;
              } else {
                let v184 = (v112 == 7u);
                p81 = v184;
              }
              if p81 {
                p82 = 1u;
                break;
              }
              let v185 = (v112 == 5u);
              if v185 {
                p82 = 8u;
                break;
              }
              p82 = 4u;
              break;
            }
            loop {
              let v186 = (p82 == 4u);
              if v186 {
                let v187 = v180 * 4u;
                let v188 = v187 >> 2u;
                let v189 = PX[(v188 * 4u) >> 2u];
                p83 = v189;
                break;
              }
              let v190 = (p82 == 2u);
              if v190 {
                let v191 = v180 >> 1u;
                let v192 = v191 * 4u;
                let v193 = v192 >> 2u;
                let v194 = PX[(v193 * 4u) >> 2u];
                let v195 = v180 & 1u;
                let v196 = v195 * 16u;
                let v197 = v196 & 31u;
                let v198 = v194 >> v197;
                let v199 = v198 & 65535u;
                p83 = v199;
                break;
              }
              let v200 = v180 >> 2u;
              let v201 = v200 * 4u;
              let v202 = v201 >> 2u;
              let v203 = PX[(v202 * 4u) >> 2u];
              let v204 = v180 & 3u;
              let v205 = v204 * 8u;
              let v206 = v205 & 31u;
              let v207 = v203 >> v206;
              let v208 = v207 & 255u;
              p83 = v208;
              break;
            }
            loop {
              if v181 {
                loop {
                  let v209 = p83 & 32768u;
                  let v210 = v209 << 16u;
                  let v211 = p83 >> 10u;
                  let v212 = v211 & 31u;
                  let v213 = p83 & 1023u;
                  let v214 = (v212 == 31u);
                  if v214 {
                    let v215 = v210 | 2139095040u;
                    let v216 = v213 << 13u;
                    let v217 = v215 | v216;
                    let v218 = bitcast<f32>(v217);
                    p84 = v218;
                    break;
                  }
                  let v219 = (v212 == 0u);
                  if v219 {
                    let v220 = (v213 == 0u);
                    if v220 {
                      let v221 = bitcast<f32>(v210);
                      p84 = v221;
                      break;
                    }
                    let v222 = f32(v213);
                    let v223 = v222 * 5.9604645E-8f;
                    let v224 = bitcast<u32>(v223);
                    let v225 = v224 | v210;
                    let v226 = bitcast<f32>(v225);
                    p84 = v226;
                    break;
                  }
                  let v227 = v212 + 112u;
                  let v228 = v227 << 23u;
                  let v229 = v210 | v228;
                  let v230 = v213 << 13u;
                  let v231 = v229 | v230;
                  let v232 = bitcast<f32>(v231);
                  p84 = v232;
                  break;
                }
                p85 = p84;
                break;
              }
              let v233 = (v112 == 2u);
              if v233 {
                let v234 = p83 << 16u;
                let v235 = bitcast<f32>(v234);
                p85 = v235;
                break;
              }
              let v236 = bitcast<f32>(p83);
              p85 = v236;
              break;
            }
            let v237 = p72 + 1u;
            let v238 = pp[0][2];
            let v239 = (v238 == 0u);
            if v239 {
              let v240 = bitcast<u32>(p85);
              let v241 = v240 & 2139095040u;
              let v242 = (v241 == 2139095040u);
              if v242 {
                let v243 = v240 & 8388607u;
                let v244 = (v243 != 0u);
                p86 = v244;
              } else {
                p86 = v242;
              }
              let v245 = !p86;
              if v245 {
                let v246 = !p69;
                if v246 {
                  p87 = v246;
                } else {
                  let v247 = (p85 > p68);
                  p87 = v247;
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
              let v248 = p71 + p85;
              p92 = p68;
              p93 = p69;
              p94 = p70;
              p95 = v248;
            }
            p96 = p92;
            p97 = p93;
            p98 = p94;
            p99 = p95;
            p100 = v237;
            continuing {
              v249 = p74 + 1u;
              p68 = p96;
              p69 = p97;
              p70 = p98;
              p71 = p99;
              p72 = p100;
              p73 = p77;
              p74 = v249;
            }
          }
          continuing {
            let v250 = p63 + 1u;
            p57 = p68;
            p58 = p69;
            p59 = p70;
            p60 = p71;
            p61 = p72;
            p62 = p73;
            p63 = v250;
          }
        }
        let v251 = pp[0][2];
        let v252 = (v251 == 0u);
        if v252 {
          let v253 = (p61 == 0u);
          if v253 {
            let v254 = (v112 == 1u);
            if v254 {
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
        let v255 = (v251 == 2u);
        if v255 {
          p64 = p62;
        } else {
          p64 = p61;
        }
        let v256 = (p61 == 0u);
        if v256 {
          p101 = bitcast<f32>(const_bits_7fc00000);
          break;
        }
        let v257 = f32(p64);
        let v258 = p60 / v257;
        p101 = v258;
        break;
      }
      let v259 = bitcast<u32>(p101);
      PO[(v119 * 4u) >> 2u] = v259;
      break;
    }
    let v260 = pp[5][0];
    let v261 = v260 / 2u;
    let v262 = v111 + v261;
    let v263 = v262 * 2u;
    let v264 = pp[0][0];
    let v265 = v260 + v264;
    let v266 = (v263 >= v265);
    if v266 {
      break;
    }
    let v267 = v262 * 4u;
    let v268 = v267 >> 2u;
    let v269 = PO[(v268 * 4u) >> 2u];
    p1 = v269;
    p2 = 0u;
    loop {
      let v270 = (p2 < 2u);
      if !(v270) {
        break;
      }
      let v271 = v263 + p2;
      let v272 = i32(v271);
      let v273 = i32(v260);
      let v274 = v272 - v273;
      let v275 = (v274 < 0i);
      if v275 {
        p3 = v275;
      } else {
        let v276 = i32(v264);
        let v277 = (v274 >= v276);
        p3 = v277;
      }
      if p3 {
        p56 = p1;
        continue;
      }
      let v278 = u32(v274);
      loop {
        let v279 = pp[4][2];
        let v280 = v278 % v279;
        let v281 = v278 / v279;
        let v282 = pp[4][1];
        let v283 = v281 % v282;
        let v284 = v281 / v282;
        let v285 = pp[4][3];
        let v286 = pp[1][1];
        let v287 = v284 * v286;
        let v288 = pp[1][2];
        let v289 = v287 * v288;
        let v290 = v285 + v289;
        let v291 = pp[2][1];
        let v292 = v283 * v291;
        let v293 = i32(v292);
        let v294 = pp[3][1];
        let v295 = i32(v294);
        let v296 = v293 - v295;
        let v297 = pp[2][2];
        let v298 = v280 * v297;
        let v299 = i32(v298);
        let v300 = pp[3][2];
        let v301 = i32(v300);
        let v302 = v299 - v301;
        p4 = -3.4028234663852885981170418348451692544e38f;
        p5 = false;
        p6 = true;
        p7 = 0.0f;
        p8 = 0u;
        p9 = 0u;
        p10 = 0u;
        loop {
          let v303 = pp[1][3];
          let v304 = (p10 < v303);
          if !(v304) {
            break;
          }
          let v305 = pp[2][3];
          let v306 = p10 * v305;
          let v307 = i32(v306);
          let v308 = v296 + v307;
          let v309 = -v295;
          let v310 = (v308 >= v309);
          if v310 {
            let v311 = pp[3][3];
            let v312 = v286 + v311;
            let v313 = i32(v312);
            let v314 = (v308 < v313);
            p13 = v314;
          } else {
            p13 = v310;
          }
          let v315 = (v308 >= 0i);
          if v315 {
            let v316 = i32(v286);
            let v317 = (v308 < v316);
            p14 = v317;
          } else {
            p14 = v315;
          }
          p15 = p4;
          p16 = p5;
          p17 = p6;
          p18 = p7;
          p19 = p8;
          p20 = p9;
          p21 = 0u;
          loop {
            let v318 = pp[2][0];
            let v319 = (p21 < v318);
            if !(v319) {
              break;
            }
            let v320 = pp[3][0];
            let v321 = p21 * v320;
            let v322 = i32(v321);
            let v323 = v302 + v322;
            if p13 {
              let v324 = -v301;
              let v325 = (v323 >= v324);
              p22 = v325;
            } else {
              p22 = p13;
            }
            if p22 {
              let v326 = pp[4][0];
              let v327 = v288 + v326;
              let v328 = i32(v327);
              let v329 = (v323 < v328);
              p23 = v329;
            } else {
              p23 = p22;
            }
            if p23 {
              let v330 = p20 + 1u;
              p24 = v330;
            } else {
              p24 = p20;
            }
            let v331 = !p14;
            if v331 {
              p25 = v331;
            } else {
              let v332 = (v323 < 0i);
              p25 = v332;
            }
            if p25 {
              p26 = p25;
            } else {
              let v333 = i32(v288);
              let v334 = (v323 >= v333);
              p26 = v334;
            }
            if p26 {
              p43 = p15;
              p44 = p16;
              p45 = p17;
              p46 = p18;
              p47 = p19;
              continue;
            }
            let v335 = u32(v308);
            let v336 = v335 * v288;
            let v337 = v290 + v336;
            let v338 = u32(v323);
            let v339 = v337 + v338;
            loop {
              v340 = (v112 == 1u);
              if v340 {
                p27 = v340;
              } else {
                let v341 = (v112 == 2u);
                p27 = v341;
              }
              if p27 {
                p29 = 2u;
                break;
              }
              let v342 = (v112 == 6u);
              if v342 {
                p28 = v342;
              } else {
                let v343 = (v112 == 7u);
                p28 = v343;
              }
              if p28 {
                p29 = 1u;
                break;
              }
              let v344 = (v112 == 5u);
              if v344 {
                p29 = 8u;
                break;
              }
              p29 = 4u;
              break;
            }
            loop {
              let v345 = (p29 == 4u);
              if v345 {
                let v346 = v339 * 4u;
                let v347 = v346 >> 2u;
                let v348 = PX[(v347 * 4u) >> 2u];
                p30 = v348;
                break;
              }
              let v349 = (p29 == 2u);
              if v349 {
                let v350 = v339 >> 1u;
                let v351 = v350 * 4u;
                let v352 = v351 >> 2u;
                let v353 = PX[(v352 * 4u) >> 2u];
                let v354 = v339 & 1u;
                let v355 = v354 * 16u;
                let v356 = v355 & 31u;
                let v357 = v353 >> v356;
                let v358 = v357 & 65535u;
                p30 = v358;
                break;
              }
              let v359 = v339 >> 2u;
              let v360 = v359 * 4u;
              let v361 = v360 >> 2u;
              let v362 = PX[(v361 * 4u) >> 2u];
              let v363 = v339 & 3u;
              let v364 = v363 * 8u;
              let v365 = v364 & 31u;
              let v366 = v362 >> v365;
              let v367 = v366 & 255u;
              p30 = v367;
              break;
            }
            loop {
              if v340 {
                loop {
                  let v368 = p30 & 32768u;
                  let v369 = v368 << 16u;
                  let v370 = p30 >> 10u;
                  let v371 = v370 & 31u;
                  let v372 = p30 & 1023u;
                  let v373 = (v371 == 31u);
                  if v373 {
                    let v374 = v369 | 2139095040u;
                    let v375 = v372 << 13u;
                    let v376 = v374 | v375;
                    let v377 = bitcast<f32>(v376);
                    p31 = v377;
                    break;
                  }
                  let v378 = (v371 == 0u);
                  if v378 {
                    let v379 = (v372 == 0u);
                    if v379 {
                      let v380 = bitcast<f32>(v369);
                      p31 = v380;
                      break;
                    }
                    let v381 = f32(v372);
                    let v382 = v381 * 5.9604645E-8f;
                    let v383 = bitcast<u32>(v382);
                    let v384 = v383 | v369;
                    let v385 = bitcast<f32>(v384);
                    p31 = v385;
                    break;
                  }
                  let v386 = v371 + 112u;
                  let v387 = v386 << 23u;
                  let v388 = v369 | v387;
                  let v389 = v372 << 13u;
                  let v390 = v388 | v389;
                  let v391 = bitcast<f32>(v390);
                  p31 = v391;
                  break;
                }
                p32 = p31;
                break;
              }
              let v392 = (v112 == 2u);
              if v392 {
                let v393 = p30 << 16u;
                let v394 = bitcast<f32>(v393);
                p32 = v394;
                break;
              }
              let v395 = bitcast<f32>(p30);
              p32 = v395;
              break;
            }
            let v396 = p19 + 1u;
            let v397 = pp[0][2];
            let v398 = (v397 == 0u);
            if v398 {
              let v399 = bitcast<u32>(p32);
              let v400 = v399 & 2139095040u;
              let v401 = (v400 == 2139095040u);
              if v401 {
                let v402 = v399 & 8388607u;
                let v403 = (v402 != 0u);
                p33 = v403;
              } else {
                p33 = v401;
              }
              let v404 = !p33;
              if v404 {
                let v405 = !p16;
                if v405 {
                  p34 = v405;
                } else {
                  let v406 = (p32 > p15);
                  p34 = v406;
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
              let v407 = p18 + p32;
              p39 = p15;
              p40 = p16;
              p41 = p17;
              p42 = v407;
            }
            p43 = p39;
            p44 = p40;
            p45 = p41;
            p46 = p42;
            p47 = v396;
            continuing {
              v408 = p21 + 1u;
              p15 = p43;
              p16 = p44;
              p17 = p45;
              p18 = p46;
              p19 = p47;
              p20 = p24;
              p21 = v408;
            }
          }
          continuing {
            let v409 = p10 + 1u;
            p4 = p15;
            p5 = p16;
            p6 = p17;
            p7 = p18;
            p8 = p19;
            p9 = p20;
            p10 = v409;
          }
        }
        let v410 = pp[0][2];
        let v411 = (v410 == 0u);
        if v411 {
          let v412 = (p8 == 0u);
          if v412 {
            let v413 = (v112 == 1u);
            if v413 {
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
        let v414 = (v410 == 2u);
        if v414 {
          p11 = p9;
        } else {
          p11 = p8;
        }
        let v415 = (p8 == 0u);
        if v415 {
          p48 = bitcast<f32>(const_bits_7fc00000);
          break;
        }
        let v416 = f32(p11);
        let v417 = p7 / v416;
        p48 = v417;
        break;
      }
      loop {
        let v418 = bitcast<u32>(p48);
        let v419 = v418 >> 16u;
        let v420 = v419 & 32768u;
        let v421 = v418 & 2147483647u;
        let v422 = (v421 > 2139095040u);
        if v422 {
          let v423 = v420 | 32256u;
          p55 = v423;
          break;
        }
        let v424 = (v421 >= 1199566848u);
        if v424 {
          let v425 = v420 | 31744u;
          p55 = v425;
          break;
        }
        let v426 = (v421 < 855638017u);
        if v426 {
          p55 = v420;
          break;
        }
        let v427 = v421 >> 23u;
        let v428 = (v427 < 113u);
        if v428 {
          let v429 = v421 & 8388607u;
          let v430 = v429 | 8388608u;
          let v431 = 126u - v427;
          let v432 = v431 & 31u;
          let v433 = v430 >> v432;
          let v434 = 1u << v432;
          let v435 = v434 - 1u;
          let v436 = v430 & v435;
          let v437 = v431 - 1u;
          let v438 = v437 & 31u;
          let v439 = 1u << v438;
          let v440 = (v436 > v439);
          if v440 {
            p53 = v440;
          } else {
            let v441 = (v436 == v439);
            if v441 {
              let v442 = v433 & 1u;
              let v443 = (v442 != 0u);
              p52 = v443;
            } else {
              p52 = v441;
            }
            p53 = p52;
          }
          if p53 {
            let v444 = v433 + 1u;
            p54 = v444;
          } else {
            p54 = v433;
          }
          let v445 = v420 | p54;
          p55 = v445;
          break;
        }
        let v446 = v421 & 8388607u;
        let v447 = v427 - 112u;
        let v448 = v447 << 10u;
        let v449 = v446 >> 13u;
        let v450 = v448 | v449;
        let v451 = v446 & 8191u;
        let v452 = (v451 > 4096u);
        if v452 {
          p50 = v452;
        } else {
          let v453 = (v451 == 4096u);
          if v453 {
            let v454 = v450 & 1u;
            let v455 = (v454 != 0u);
            p49 = v455;
          } else {
            p49 = v453;
          }
          p50 = p49;
        }
        if p50 {
          let v456 = v450 + 1u;
          p51 = v456;
        } else {
          p51 = v450;
        }
        let v457 = v420 | p51;
        p55 = v457;
        break;
      }
      let v458 = p2 * 16u;
      let v459 = v458 & 31u;
      let v460 = 65535u << v459;
      let v461 = ~v460;
      let v462 = p1 & v461;
      let v463 = p55 << v459;
      let v464 = v463 & v460;
      let v465 = v462 | v464;
      p56 = v465;
      continuing {
        v466 = p2 + 1u;
        p1 = p56;
        p2 = v466;
      }
    }
    PO[(v268 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
