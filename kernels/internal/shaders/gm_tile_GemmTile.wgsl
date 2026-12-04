var<private> kErfInv: array<f32, 80>;
@group(0) @binding(4) var<uniform> gp: array<vec4<u32>, 7>;
@group(0) @binding(0) var<storage, read_write> GA: array<u32>;
@group(0) @binding(1) var<storage, read_write> GB: array<u32>;
@group(0) @binding(2) var<storage, read_write> GC: array<u32>;
@group(0) @binding(3) var<storage, read_write> GBias: array<u32>;
var<workgroup> As: array<f32, 1024>;
var<workgroup> Bs: array<f32, 1024>;

@compute @workgroup_size(256, 1, 1)
fn GemmTile(@builtin(workgroup_id) a_GemmTile_gid: vec3<u32>, @builtin(local_invocation_id) a_GemmTile_tid: vec3<u32>) {
  var l0_acc: array<f32, 16>;
  var p2: f32;
  var p3: f32;
  var p4: f32;
  var p5: f32;
  var p6: f32;
  var p7: f32;
  var p8: f32;
  var p9: f32;
  var p10: f32;
  var p11: f32;
  var p12: f32;
  var p13: f32;
  var p14: f32;
  var p15: f32;
  var p16: f32;
  var p17: f32;
  var p18: u32;
  var p19: f32;
  var p20: u32;
  var p21: f32;
  var p22: u32;
  var p23: bool;
  var p24: f32;
  var p25: u32;
  var p26: f32;
  var p27: f32;
  var p28: bool;
  var p29: f32;
  var p30: f32;
  var p31: f32;
  var p32: f32;
  var p33: u32;
  var p34: f32;
  var p35: f32;
  var p36: f32;
  var p37: f32;
  var p38: bool;
  var p39: f32;
  var p40: f32;
  var p41: f32;
  var p42: u32;
  var p43: f32;
  var p44: f32;
  var p45: f32;
  var p46: f32;
  var p47: bool;
  var p48: f32;
  var p49: f32;
  var p50: f32;
  var p51: bool;
  var p52: f32;
  var p53: f32;
  var p54: f32;
  var p55: f32;
  var p56: u32;
  var p57: f32;
  var p58: f32;
  var p59: f32;
  var p60: f32;
  var p61: f32;
  var p62: f32;
  var p63: f32;
  var p64: f32;
  var p65: f32;
  var p66: f32;
  var p67: f32;
  var p68: f32;
  var p69: f32;
  var p70: f32;
  var p71: f32;
  var p72: f32;
  var p73: u32;
  var p74: bool;
  var p75: u32;
  var p76: bool;
  var p77: bool;
  var p78: u32;
  var p79: u32;
  var p80: f32;
  var p81: f32;
  var p82: f32;
  var p83: bool;
  var p84: u32;
  var p85: bool;
  var p86: bool;
  var p87: u32;
  var p88: u32;
  var p89: f32;
  var p90: f32;
  var p91: f32;
  var v149: bool;
  var v223: bool;
  let v91 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v91;
  let v92 = a_GemmTile_gid;
  let v93 = a_GemmTile_tid;
  loop {
    let v94 = v92[1];
    let v95 = gp[5][3];
    let v96 = v94 * v95;
    let v97 = v92[0];
    let v98 = v96 + v97;
    let v99 = gp[6][0];
    let v100 = gp[6][1];
    let v101 = v99 * v100;
    let v102 = v98 / v101;
    let v103 = v98 % v101;
    let v104 = v103 / v100;
    let v105 = v103 % v100;
    let v106 = gp[1][0];
    let v107 = (v102 >= v106);
    if v107 {
      break;
    }
    let v108 = v93[0];
    let v109 = v108 % 16u;
    let v110 = v108 / 16u;
    let v111 = gp[1][1];
    let v112 = v111 & 1u;
    let v113 = (v112 != 0u);
    let v114 = v111 & 2u;
    let v115 = (v114 != 0u);
    let v116 = gp[2][3];
    let v117 = gp[3][2];
    let v118 = v102 * v117;
    let v119 = v116 + v118;
    let v120 = gp[3][0];
    let v121 = gp[3][3];
    let v122 = v102 * v121;
    let v123 = v120 + v122;
    let v124 = gp[3][1];
    let v125 = gp[4][0];
    let v126 = v102 * v125;
    let v127 = v124 + v126;
    p2 = 0.0f;
    p3 = 0.0f;
    p4 = 0.0f;
    p5 = 0.0f;
    p6 = 0.0f;
    p7 = 0.0f;
    p8 = 0.0f;
    p9 = 0.0f;
    p10 = 0.0f;
    p11 = 0.0f;
    p12 = 0.0f;
    p13 = 0.0f;
    p14 = 0.0f;
    p15 = 0.0f;
    p16 = 0.0f;
    p17 = 0.0f;
    p18 = 0u;
    loop {
      let v128 = gp[0][3];
      let v129 = (p18 < v128);
      if !(v129) {
        break;
      }
      p56 = 0u;
      loop {
        let v130 = (p56 < 4u);
        if !(v130) {
          break;
        }
        let v131 = p56 * 256u;
        let v132 = v108 + v131;
        let v133 = v132 / 16u;
        let v134 = v132 % 16u;
        let v135 = v104 * 64u;
        let v136 = v135 + v133;
        let v137 = p18 + v134;
        let v138 = gp[0][1];
        let v139 = (v136 < v138);
        if v139 {
          let v140 = (v137 < v128);
          p74 = v140;
        } else {
          p74 = v139;
        }
        if p74 {
          let v141 = gp[0][0];
          if v113 {
            let v142 = gp[2][0];
            let v143 = v137 * v142;
            let v144 = v143 + v136;
            p75 = v144;
          } else {
            let v145 = gp[2][0];
            let v146 = v136 * v145;
            let v147 = v146 + v137;
            p75 = v147;
          }
          let v148 = v119 + p75;
          loop {
            v149 = (v141 == 1u);
            if v149 {
              p76 = v149;
            } else {
              let v150 = (v141 == 2u);
              p76 = v150;
            }
            if p76 {
              p78 = 2u;
              break;
            }
            let v151 = (v141 == 6u);
            if v151 {
              p77 = v151;
            } else {
              let v152 = (v141 == 7u);
              p77 = v152;
            }
            if p77 {
              p78 = 1u;
              break;
            }
            let v153 = (v141 == 5u);
            if v153 {
              p78 = 8u;
              break;
            }
            p78 = 4u;
            break;
          }
          loop {
            let v154 = (p78 == 4u);
            if v154 {
              let v155 = v148 * 4u;
              let v156 = v155 >> 2u;
              let v157 = GA[(v156 * 4u) >> 2u];
              p79 = v157;
              break;
            }
            let v158 = (p78 == 2u);
            if v158 {
              let v159 = v148 >> 1u;
              let v160 = v159 * 4u;
              let v161 = v160 >> 2u;
              let v162 = GA[(v161 * 4u) >> 2u];
              let v163 = v148 & 1u;
              let v164 = v163 * 16u;
              let v165 = v164 & 31u;
              let v166 = v162 >> v165;
              let v167 = v166 & 65535u;
              p79 = v167;
              break;
            }
            let v168 = v148 >> 2u;
            let v169 = v168 * 4u;
            let v170 = v169 >> 2u;
            let v171 = GA[(v170 * 4u) >> 2u];
            let v172 = v148 & 3u;
            let v173 = v172 * 8u;
            let v174 = v173 & 31u;
            let v175 = v171 >> v174;
            let v176 = v175 & 255u;
            p79 = v176;
            break;
          }
          loop {
            if v149 {
              loop {
                let v177 = p79 & 32768u;
                let v178 = v177 << 16u;
                let v179 = p79 >> 10u;
                let v180 = v179 & 31u;
                let v181 = p79 & 1023u;
                let v182 = (v180 == 31u);
                if v182 {
                  let v183 = v178 | 2139095040u;
                  let v184 = v181 << 13u;
                  let v185 = v183 | v184;
                  let v186 = bitcast<f32>(v185);
                  p80 = v186;
                  break;
                }
                let v187 = (v180 == 0u);
                if v187 {
                  let v188 = (v181 == 0u);
                  if v188 {
                    let v189 = bitcast<f32>(v178);
                    p80 = v189;
                    break;
                  }
                  let v190 = f32(v181);
                  let v191 = v190 * 5.9604645E-8f;
                  let v192 = bitcast<u32>(v191);
                  let v193 = v192 | v178;
                  let v194 = bitcast<f32>(v193);
                  p80 = v194;
                  break;
                }
                let v195 = v180 + 112u;
                let v196 = v195 << 23u;
                let v197 = v178 | v196;
                let v198 = v181 << 13u;
                let v199 = v197 | v198;
                let v200 = bitcast<f32>(v199);
                p80 = v200;
                break;
              }
              p81 = p80;
              break;
            }
            let v201 = (v141 == 2u);
            if v201 {
              let v202 = p79 << 16u;
              let v203 = bitcast<f32>(v202);
              p81 = v203;
              break;
            }
            let v204 = bitcast<f32>(p79);
            p81 = v204;
            break;
          }
          p82 = p81;
        } else {
          p82 = 0.0f;
        }
        let v205 = v133 * 16u;
        let v206 = v205 + v134;
        As[v206] = p82;
        let v207 = v132 / 64u;
        let v208 = v132 % 64u;
        let v209 = p18 + v207;
        let v210 = v105 * 64u;
        let v211 = v210 + v208;
        let v212 = (v209 < v128);
        if v212 {
          let v213 = gp[0][2];
          let v214 = (v211 < v213);
          p83 = v214;
        } else {
          p83 = v212;
        }
        if p83 {
          let v215 = gp[0][0];
          if v115 {
            let v216 = gp[2][1];
            let v217 = v211 * v216;
            let v218 = v217 + v209;
            p84 = v218;
          } else {
            let v219 = gp[2][1];
            let v220 = v209 * v219;
            let v221 = v220 + v211;
            p84 = v221;
          }
          let v222 = v123 + p84;
          loop {
            v223 = (v215 == 1u);
            if v223 {
              p85 = v223;
            } else {
              let v224 = (v215 == 2u);
              p85 = v224;
            }
            if p85 {
              p87 = 2u;
              break;
            }
            let v225 = (v215 == 6u);
            if v225 {
              p86 = v225;
            } else {
              let v226 = (v215 == 7u);
              p86 = v226;
            }
            if p86 {
              p87 = 1u;
              break;
            }
            let v227 = (v215 == 5u);
            if v227 {
              p87 = 8u;
              break;
            }
            p87 = 4u;
            break;
          }
          loop {
            let v228 = (p87 == 4u);
            if v228 {
              let v229 = v222 * 4u;
              let v230 = v229 >> 2u;
              let v231 = GB[(v230 * 4u) >> 2u];
              p88 = v231;
              break;
            }
            let v232 = (p87 == 2u);
            if v232 {
              let v233 = v222 >> 1u;
              let v234 = v233 * 4u;
              let v235 = v234 >> 2u;
              let v236 = GB[(v235 * 4u) >> 2u];
              let v237 = v222 & 1u;
              let v238 = v237 * 16u;
              let v239 = v238 & 31u;
              let v240 = v236 >> v239;
              let v241 = v240 & 65535u;
              p88 = v241;
              break;
            }
            let v242 = v222 >> 2u;
            let v243 = v242 * 4u;
            let v244 = v243 >> 2u;
            let v245 = GB[(v244 * 4u) >> 2u];
            let v246 = v222 & 3u;
            let v247 = v246 * 8u;
            let v248 = v247 & 31u;
            let v249 = v245 >> v248;
            let v250 = v249 & 255u;
            p88 = v250;
            break;
          }
          loop {
            if v223 {
              loop {
                let v251 = p88 & 32768u;
                let v252 = v251 << 16u;
                let v253 = p88 >> 10u;
                let v254 = v253 & 31u;
                let v255 = p88 & 1023u;
                let v256 = (v254 == 31u);
                if v256 {
                  let v257 = v252 | 2139095040u;
                  let v258 = v255 << 13u;
                  let v259 = v257 | v258;
                  let v260 = bitcast<f32>(v259);
                  p89 = v260;
                  break;
                }
                let v261 = (v254 == 0u);
                if v261 {
                  let v262 = (v255 == 0u);
                  if v262 {
                    let v263 = bitcast<f32>(v252);
                    p89 = v263;
                    break;
                  }
                  let v264 = f32(v255);
                  let v265 = v264 * 5.9604645E-8f;
                  let v266 = bitcast<u32>(v265);
                  let v267 = v266 | v252;
                  let v268 = bitcast<f32>(v267);
                  p89 = v268;
                  break;
                }
                let v269 = v254 + 112u;
                let v270 = v269 << 23u;
                let v271 = v252 | v270;
                let v272 = v255 << 13u;
                let v273 = v271 | v272;
                let v274 = bitcast<f32>(v273);
                p89 = v274;
                break;
              }
              p90 = p89;
              break;
            }
            let v275 = (v215 == 2u);
            if v275 {
              let v276 = p88 << 16u;
              let v277 = bitcast<f32>(v276);
              p90 = v277;
              break;
            }
            let v278 = bitcast<f32>(p88);
            p90 = v278;
            break;
          }
          p91 = p90;
        } else {
          p91 = 0.0f;
        }
        let v279 = v207 * 64u;
        let v280 = v279 + v208;
        Bs[v280] = p91;
        continuing {
          let v281 = p56 + 1u;
          p56 = v281;
        }
      }
      workgroupBarrier();
      p57 = p2;
      p58 = p3;
      p59 = p4;
      p60 = p5;
      p61 = p6;
      p62 = p7;
      p63 = p8;
      p64 = p9;
      p65 = p10;
      p66 = p11;
      p67 = p12;
      p68 = p13;
      p69 = p14;
      p70 = p15;
      p71 = p16;
      p72 = p17;
      p73 = 0u;
      loop {
        let v282 = (p73 < 16u);
        if !(v282) {
          break;
        }
        let v283 = v110 * 16u;
        let v284 = v283 + p73;
        let v285 = As[v284];
        let v286 = v110 + 16u;
        let v287 = v286 * 16u;
        let v288 = v287 + p73;
        let v289 = As[v288];
        let v290 = v110 + 32u;
        let v291 = v290 * 16u;
        let v292 = v291 + p73;
        let v293 = As[v292];
        let v294 = v110 + 48u;
        let v295 = v294 * 16u;
        let v296 = v295 + p73;
        let v297 = As[v296];
        let v298 = p73 * 64u;
        let v299 = v298 + v109;
        let v300 = Bs[v299];
        let v301 = v299 + 16u;
        let v302 = Bs[v301];
        let v303 = v299 + 32u;
        let v304 = Bs[v303];
        let v305 = v299 + 48u;
        let v306 = Bs[v305];
        let v307 = v285 * v300;
        let v308 = p57 + v307;
        let v309 = v285 * v302;
        let v310 = p58 + v309;
        let v311 = v285 * v304;
        let v312 = p59 + v311;
        let v313 = v285 * v306;
        let v314 = p60 + v313;
        let v315 = v289 * v300;
        let v316 = p61 + v315;
        let v317 = v289 * v302;
        let v318 = p62 + v317;
        let v319 = v289 * v304;
        let v320 = p63 + v319;
        let v321 = v289 * v306;
        let v322 = p64 + v321;
        let v323 = v293 * v300;
        let v324 = p65 + v323;
        let v325 = v293 * v302;
        let v326 = p66 + v325;
        let v327 = v293 * v304;
        let v328 = p67 + v327;
        let v329 = v293 * v306;
        let v330 = p68 + v329;
        let v331 = v297 * v300;
        let v332 = p69 + v331;
        let v333 = v297 * v302;
        let v334 = p70 + v333;
        let v335 = v297 * v304;
        let v336 = p71 + v335;
        let v337 = v297 * v306;
        let v338 = p72 + v337;
        continuing {
          let v339 = p73 + 1u;
          p57 = v308;
          p58 = v310;
          p59 = v312;
          p60 = v314;
          p61 = v316;
          p62 = v318;
          p63 = v320;
          p64 = v322;
          p65 = v324;
          p66 = v326;
          p67 = v328;
          p68 = v330;
          p69 = v332;
          p70 = v334;
          p71 = v336;
          p72 = v338;
          p73 = v339;
        }
      }
      workgroupBarrier();
      continuing {
        let v340 = p18 + 16u;
        p2 = p57;
        p3 = p58;
        p4 = p59;
        p5 = p60;
        p6 = p61;
        p7 = p62;
        p8 = p63;
        p9 = p64;
        p10 = p65;
        p11 = p66;
        p12 = p67;
        p13 = p68;
        p14 = p69;
        p15 = p70;
        p16 = p71;
        p17 = p72;
        p18 = v340;
      }
    }
    let v341 = array<f32, 16>(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17);
    l0_acc = v341;
    p19 = f32();
    p20 = 0u;
    loop {
      let v342 = (p20 < 4u);
      if !(v342) {
        break;
      }
      p21 = p19;
      p22 = 0u;
      loop {
        let v343 = (p22 < 4u);
        if !(v343) {
          break;
        }
        let v344 = v104 * 64u;
        let v345 = v344 + v110;
        let v346 = 16u * p20;
        let v347 = v345 + v346;
        let v348 = v105 * 64u;
        let v349 = v348 + v109;
        let v350 = 16u * p22;
        let v351 = v349 + v350;
        let v352 = gp[0][1];
        let v353 = (v347 < v352);
        if v353 {
          let v354 = gp[0][2];
          let v355 = (v351 < v354);
          p23 = v355;
        } else {
          p23 = v353;
        }
        if p23 {
          let v356 = gp[2][2];
          let v357 = v347 * v356;
          let v358 = v127 + v357;
          let v359 = v358 + v351;
          let v360 = bitcast<f32>(gp[1][2]);
          let v361 = p20 * 4u;
          let v362 = v361 + p22;
          let v363 = l0_acc[v362];
          let v364 = v360 * v363;
          let v365 = bitcast<f32>(gp[1][3]);
          let v366 = (v365 != 0.0f);
          if v366 {
            let v367 = v359 * 4u;
            let v368 = v367 >> 2u;
            let v369 = GC[(v368 * 4u) >> 2u];
            let v370 = bitcast<f32>(v369);
            let v371 = v365 * v370;
            let v372 = v364 + v371;
            p24 = v372;
          } else {
            p24 = v364;
          }
          let v373 = gp[4][1];
          let v374 = (v373 != 0u);
          if v374 {
            let v375 = gp[4][2];
            let v376 = gp[4][3];
            let v377 = (v376 != 0u);
            if v377 {
              p25 = v347;
            } else {
              p25 = v351;
            }
            let v378 = v375 + p25;
            let v379 = v378 * 4u;
            let v380 = v379 >> 2u;
            let v381 = GBias[(v380 * 4u) >> 2u];
            let v382 = bitcast<f32>(v381);
            let v383 = p24 + v382;
            p26 = v383;
          } else {
            p26 = p24;
          }
          let v384 = gp[5][0];
          let v385 = (v384 != 255u);
          if v385 {
            let v386 = bitcast<f32>(gp[5][1]);
            let v387 = bitcast<f32>(gp[5][2]);
            loop {
              switch v384 {
                case 1u: {
                  let v388 = bitcast<u32>(p26);
                  let v389 = v388 ^ 2147483648u;
                  let v390 = bitcast<f32>(v389);
                  p50 = v390;
                  p51 = true;
                }
                case 2u: {
                  let v391 = bitcast<u32>(p26);
                  let v392 = v391 & 2147483647u;
                  let v393 = bitcast<f32>(v392);
                  p50 = v393;
                  p51 = true;
                }
                case 3u: {
                  let v394 = sqrt(p26);
                  p50 = v394;
                  p51 = true;
                }
                case 4u: {
                  let v395 = 1.0f / p26;
                  p50 = v395;
                  p51 = true;
                }
                case 5u: {
                  let v396 = exp(p26);
                  p50 = v396;
                  p51 = true;
                }
                case 6u: {
                  let v397 = log(p26);
                  p50 = v397;
                  p51 = true;
                }
                case 7u: {
                  let v398 = abs(p26);
                  let v399 = min(v398, 20.0f);
                  let v400 = -2.0f * v399;
                  let v401 = exp(v400);
                  let v402 = 1.0f - v401;
                  let v403 = 1.0f + v401;
                  let v404 = v402 / v403;
                  let v405 = (p26 < 0.0f);
                  if v405 {
                    let v406 = -v404;
                    p49 = v406;
                  } else {
                    let v407 = bitcast<u32>(p26);
                    let v408 = v407 & 2139095040u;
                    let v409 = (v408 == 2139095040u);
                    if v409 {
                      let v410 = v407 & 8388607u;
                      let v411 = (v410 != 0u);
                      p47 = v411;
                    } else {
                      p47 = v409;
                    }
                    if p47 {
                      p48 = p26;
                    } else {
                      p48 = v404;
                    }
                    p49 = p48;
                  }
                  p50 = p49;
                  p51 = true;
                }
                case 8u: {
                  loop {
                    let v412 = abs(p26);
                    let v413 = (v412 >= 3.9f);
                    if v413 {
                      let v414 = (p26 < 0.0f);
                      if v414 {
                        p45 = -1.0f;
                      } else {
                        p45 = 1.0f;
                      }
                      p46 = p45;
                      break;
                    }
                    let v415 = v412 * v412;
                    let v416 = 2.0f * v415;
                    p40 = v412;
                    p41 = v412;
                    p42 = 0u;
                    loop {
                      let v417 = (p42 < 80u);
                      if !(v417) {
                        p43 = p41;
                        break;
                      }
                      let v418 = p40 * v416;
                      let v419 = kErfInv[p42];
                      let v420 = v418 * v419;
                      let v421 = p41 + v420;
                      let v422 = v421 * 1E-8f;
                      let v423 = (v420 < v422);
                      if v423 {
                        p43 = v421;
                        break;
                      }
                      continuing {
                        let v424 = p42 + 1u;
                        p40 = v420;
                        p41 = v421;
                        p42 = v424;
                      }
                    }
                    let v425 = -v415;
                    let v426 = exp(v425);
                    let v427 = 1.1283792f * v426;
                    let v428 = v427 * p43;
                    let v429 = (p26 < 0.0f);
                    if v429 {
                      let v430 = -v428;
                      p44 = v430;
                    } else {
                      p44 = v428;
                    }
                    p46 = p44;
                    break;
                  }
                  p50 = p46;
                  p51 = true;
                }
                case 9u: {
                  let v431 = -p26;
                  let v432 = exp(v431);
                  let v433 = 1.0f + v432;
                  let v434 = 1.0f / v433;
                  p50 = v434;
                  p51 = true;
                }
                case 10u: {
                  let v435 = bitcast<u32>(p26);
                  let v436 = v435 & 2139095040u;
                  let v437 = (v436 == 2139095040u);
                  if v437 {
                    let v438 = v435 & 8388607u;
                    let v439 = (v438 != 0u);
                    p38 = v439;
                  } else {
                    p38 = v437;
                  }
                  if p38 {
                    p39 = p26;
                  } else {
                    let v440 = max(p26, 0.0f);
                    p39 = v440;
                  }
                  p50 = p39;
                  p51 = true;
                }
                case 11u: {
                  let v441 = p26 * 0.70710677f;
                  loop {
                    let v442 = abs(v441);
                    let v443 = (v442 >= 3.9f);
                    if v443 {
                      let v444 = (v441 < 0.0f);
                      if v444 {
                        p36 = -1.0f;
                      } else {
                        p36 = 1.0f;
                      }
                      p37 = p36;
                      break;
                    }
                    let v445 = v442 * v442;
                    let v446 = 2.0f * v445;
                    p31 = v442;
                    p32 = v442;
                    p33 = 0u;
                    loop {
                      let v447 = (p33 < 80u);
                      if !(v447) {
                        p34 = p32;
                        break;
                      }
                      let v448 = p31 * v446;
                      let v449 = kErfInv[p33];
                      let v450 = v448 * v449;
                      let v451 = p32 + v450;
                      let v452 = v451 * 1E-8f;
                      let v453 = (v450 < v452);
                      if v453 {
                        p34 = v451;
                        break;
                      }
                      continuing {
                        let v454 = p33 + 1u;
                        p31 = v450;
                        p32 = v451;
                        p33 = v454;
                      }
                    }
                    let v455 = -v445;
                    let v456 = exp(v455);
                    let v457 = 1.1283792f * v456;
                    let v458 = v457 * p34;
                    let v459 = (v441 < 0.0f);
                    if v459 {
                      let v460 = -v458;
                      p35 = v460;
                    } else {
                      p35 = v458;
                    }
                    p37 = p35;
                    break;
                  }
                  let v461 = 1.0f + p37;
                  let v462 = p26 * 0.5f;
                  let v463 = v462 * v461;
                  p50 = v463;
                  p51 = true;
                }
                case 12u: {
                  let v464 = p26 * p26;
                  let v465 = v464 * p26;
                  let v466 = 0.044715f * v465;
                  let v467 = p26 + v466;
                  let v468 = 0.7978846f * v467;
                  let v469 = abs(v468);
                  let v470 = min(v469, 20.0f);
                  let v471 = -2.0f * v470;
                  let v472 = exp(v471);
                  let v473 = 1.0f - v472;
                  let v474 = 1.0f + v472;
                  let v475 = v473 / v474;
                  let v476 = (v468 < 0.0f);
                  if v476 {
                    let v477 = -v475;
                    p30 = v477;
                  } else {
                    let v478 = bitcast<u32>(v468);
                    let v479 = v478 & 2139095040u;
                    let v480 = (v479 == 2139095040u);
                    if v480 {
                      let v481 = v478 & 8388607u;
                      let v482 = (v481 != 0u);
                      p28 = v482;
                    } else {
                      p28 = v480;
                    }
                    if p28 {
                      p29 = v468;
                    } else {
                      p29 = v475;
                    }
                    p30 = p29;
                  }
                  let v483 = 1.0f + p30;
                  let v484 = 0.5f * p26;
                  let v485 = v484 * v483;
                  p50 = v485;
                  p51 = true;
                }
                case 13u: {
                  let v486 = -p26;
                  let v487 = exp(v486);
                  let v488 = 1.0f + v487;
                  let v489 = p26 / v488;
                  p50 = v489;
                  p51 = true;
                }
                case 14u: {
                  let v490 = v386 * p26;
                  let v491 = v490 + v387;
                  let v492 = min(1.0f, v491);
                  let v493 = max(0.0f, v492);
                  p50 = v493;
                  p51 = true;
                }
                case 15u: {
                  let v494 = p26 / 6.0f;
                  let v495 = v494 + 0.5f;
                  let v496 = min(1.0f, v495);
                  let v497 = max(0.0f, v496);
                  let v498 = p26 * v497;
                  p50 = v498;
                  p51 = true;
                }
                case 16u: {
                  let v499 = max(p26, v386);
                  let v500 = min(v499, v387);
                  p50 = v500;
                  p51 = true;
                }
                case 17u: {
                  let v501 = (p26 >= 0.0f);
                  if v501 {
                    p27 = p26;
                  } else {
                    let v502 = v386 * p26;
                    p27 = v502;
                  }
                  p50 = p27;
                  p51 = true;
                }
                default: {
                  p50 = p21;
                  p51 = false;
                }
              }
              if p51 {
                p52 = p50;
                break;
              }
              p52 = p26;
              break;
            }
            p53 = p52;
            p54 = p52;
          } else {
            p53 = p21;
            p54 = p26;
          }
          let v503 = v359 * 4u;
          let v504 = v503 >> 2u;
          let v505 = bitcast<u32>(p54);
          GC[(v504 * 4u) >> 2u] = v505;
          p55 = p53;
        } else {
          p55 = p21;
        }
        continuing {
          let v506 = p22 + 1u;
          p21 = p55;
          p22 = v506;
        }
      }
      continuing {
        let v507 = p20 + 1u;
        p19 = p21;
        p20 = v507;
      }
    }
    break;
  }
  return;
}
