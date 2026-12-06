var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> kErfInv: array<f32, 80>;
@group(0) @binding(7) var<uniform> ap: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> AQ: array<u32>;
@group(0) @binding(1) var<storage, read_write> AK: array<u32>;
@group(0) @binding(2) var<storage, read_write> AV: array<u32>;
@group(0) @binding(3) var<storage, read_write> AO: array<atomic<u32>>;
@group(0) @binding(4) var<storage, read_write> AM: array<u32>;
@group(0) @binding(5) var<storage, read_write> AKL: array<u32>;
@group(0) @binding(6) var<storage, read_write> AS: array<u32>;
var<workgroup> Ks: array<f32, 2048>;
var<workgroup> Vs: array<f32, 2048>;

@compute @workgroup_size(64, 1, 1)
fn AttnMain(@builtin(workgroup_id) a_AttnMain_gid: vec3<u32>, @builtin(local_invocation_id) a_AttnMain_tid: vec3<u32>) {
  var l0_qv: array<f32, 128>;
  var l1_acc: array<f32, 129>;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: u32;
  var p8: f32;
  var p9: f32;
  var p10: bool;
  var p11: u32;
  var p12: u32;
  var p13: f32;
  var p14: f32;
  var p15: bool;
  var p16: u32;
  var p17: bool;
  var p18: bool;
  var p19: u32;
  var p20: bool;
  var p21: bool;
  var p22: u32;
  var p23: u32;
  var p24: u32;
  var p25: bool;
  var p26: f32;
  var p27: f32;
  var p28: bool;
  var p29: u32;
  var p30: bool;
  var p31: bool;
  var p32: u32;
  var p33: bool;
  var p34: bool;
  var p35: u32;
  var p36: u32;
  var p37: u32;
  var p38: f32;
  var p39: f32;
  var p40: bool;
  var p41: u32;
  var p42: bool;
  var p43: bool;
  var p44: u32;
  var p45: bool;
  var p46: bool;
  var p47: u32;
  var p48: u32;
  var p49: u32;
  var p50: f32;
  var p51: f32;
  var p52: bool;
  var p53: u32;
  var p54: bool;
  var p55: bool;
  var p56: u32;
  var p57: bool;
  var p58: bool;
  var p59: u32;
  var p60: u32;
  var p61: u32;
  var p62: f32;
  var p63: f32;
  var p64: u32;
  var p65: u32;
  var p66: u32;
  var p67: u32;
  var p68: f32;
  var p69: f32;
  var p70: bool;
  var p71: u32;
  var p72: f32;
  var p73: u32;
  var p74: f32;
  var p75: bool;
  var p76: bool;
  var p77: u32;
  var p78: f32;
  var p79: f32;
  var p80: u32;
  var p81: f32;
  var p82: f32;
  var p83: bool;
  var p84: bool;
  var p85: bool;
  var p86: bool;
  var p87: u32;
  var p88: u32;
  var p89: f32;
  var p90: f32;
  var p91: bool;
  var p92: bool;
  var p93: u32;
  var p94: u32;
  var p95: f32;
  var p96: f32;
  var p97: f32;
  var p98: f32;
  var p99: bool;
  var p100: bool;
  var p101: bool;
  var p102: u32;
  var p103: u32;
  var p104: f32;
  var p105: f32;
  var p106: f32;
  var v160: bool;
  var v271: bool;
  var v440: u32;
  var v501: bool;
  let v106 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v106;
  let v107 = a_AttnMain_gid;
  let v108 = a_AttnMain_tid;
  loop {
    let v109 = v108[0];
    let v110 = v107[1];
    let v111 = ap[7][3];
    let v112 = v110 * v111;
    let v113 = v107[0];
    let v114 = v112 + v113;
    let v115 = ap[1][0];
    let v116 = v115 + 64u;
    let v117 = v116 - 1u;
    let v118 = v117 / 64u;
    let v119 = v114 % v118;
    let v120 = v114 / v118;
    let v121 = ap[0][2];
    let v122 = v120 % v121;
    let v123 = v120 / v121;
    let v124 = ap[0][1];
    let v125 = v123 % v124;
    let v126 = v123 / v124;
    let v127 = ap[0][0];
    let v128 = v127 >> 8u;
    let v129 = v128 & 255u;
    let v130 = (v126 >= v129);
    if v130 {
      break;
    }
    let v131 = v127 & 3u;
    let v132 = v127 & 4u;
    let v133 = (v132 != 0u);
    let v134 = v127 & 8u;
    let v135 = (v134 != 0u);
    let v136 = v127 & 16u;
    let v137 = (v136 != 0u);
    let v138 = v127 & 32u;
    let v139 = (v138 != 0u);
    let v140 = v119 * 64u;
    let v141 = v140 + v109;
    let v142 = (v141 < v115);
    let v143 = ap[0][3];
    let v144 = v121 / v143;
    let v145 = v122 / v144;
    l0_qv = array<f32, 128>();
    let v146 = ap[2][2];
    let v147 = ap[2][3];
    let v148 = v125 * v147;
    let v149 = v146 + v148;
    let v150 = ap[3][0];
    let v151 = v122 * v150;
    let v152 = v149 + v151;
    let v153 = ap[3][1];
    let v154 = v141 * v153;
    let v155 = v152 + v154;
    p3 = 0u;
    loop {
      let v156 = (p3 < 128u);
      if !(v156) {
        break;
      }
      if v142 {
        let v157 = ap[1][2];
        let v158 = (p3 < v157);
        p99 = v158;
      } else {
        p99 = v142;
      }
      if p99 {
        let v159 = v155 + p3;
        loop {
          v160 = (v131 == 1u);
          if v160 {
            p100 = v160;
          } else {
            let v161 = (v131 == 2u);
            p100 = v161;
          }
          if p100 {
            p102 = 2u;
            break;
          }
          let v162 = (v131 == 6u);
          if v162 {
            p101 = v162;
          } else {
            let v163 = (v131 == 7u);
            p101 = v163;
          }
          if p101 {
            p102 = 1u;
            break;
          }
          let v164 = (v131 == 5u);
          if v164 {
            p102 = 8u;
            break;
          }
          p102 = 4u;
          break;
        }
        loop {
          let v165 = (p102 == 4u);
          if v165 {
            let v166 = v159 * 4u;
            let v167 = v166 >> 2u;
            let v168 = AQ[(v167 * 4u) >> 2u];
            p103 = v168;
            break;
          }
          let v169 = (p102 == 2u);
          if v169 {
            let v170 = v159 >> 1u;
            let v171 = v170 * 4u;
            let v172 = v171 >> 2u;
            let v173 = AQ[(v172 * 4u) >> 2u];
            let v174 = v159 & 1u;
            let v175 = v174 * 16u;
            let v176 = v175 & 31u;
            let v177 = v173 >> v176;
            let v178 = v177 & 65535u;
            p103 = v178;
            break;
          }
          let v179 = v159 >> 2u;
          let v180 = v179 * 4u;
          let v181 = v180 >> 2u;
          let v182 = AQ[(v181 * 4u) >> 2u];
          let v183 = v159 & 3u;
          let v184 = v183 * 8u;
          let v185 = v184 & 31u;
          let v186 = v182 >> v185;
          let v187 = v186 & 255u;
          p103 = v187;
          break;
        }
        loop {
          if v160 {
            loop {
              let v188 = p103 & 32768u;
              let v189 = v188 << 16u;
              let v190 = p103 >> 10u;
              let v191 = v190 & 31u;
              let v192 = p103 & 1023u;
              let v193 = (v191 == 31u);
              if v193 {
                let v194 = v189 | 2139095040u;
                let v195 = v192 << 13u;
                let v196 = v194 | v195;
                let v197 = bitcast<f32>(v196);
                p104 = v197;
                break;
              }
              let v198 = (v191 == 0u);
              if v198 {
                let v199 = (v192 == 0u);
                if v199 {
                  let v200 = bitcast<f32>(v189);
                  p104 = v200;
                  break;
                }
                let v201 = f32(v192);
                let v202 = v201 * 5.9604645E-8f;
                let v203 = bitcast<u32>(v202);
                let v204 = v203 | v189;
                let v205 = bitcast<f32>(v204);
                p104 = v205;
                break;
              }
              let v206 = v191 + 112u;
              let v207 = v206 << 23u;
              let v208 = v189 | v207;
              let v209 = v192 << 13u;
              let v210 = v208 | v209;
              let v211 = bitcast<f32>(v210);
              p104 = v211;
              break;
            }
            p105 = p104;
            break;
          }
          let v212 = (v131 == 2u);
          if v212 {
            let v213 = p103 << 16u;
            let v214 = bitcast<f32>(v213);
            p105 = v214;
            break;
          }
          let v215 = bitcast<f32>(p103);
          p105 = v215;
          break;
        }
        p106 = p105;
      } else {
        p106 = 0.0f;
      }
      l0_qv[p3] = p106;
      continuing {
        let v216 = p3 + 1u;
        p3 = v216;
      }
    }
    let v217 = ap[7][2];
    let v218 = v126 * v217;
    let v219 = ap[1][1];
    let v220 = v218 + v217;
    let v221 = min(v219, v220);
    if v135 {
      let v222 = ap[2][1];
      let v223 = v222 + v125;
      let v224 = v223 * 4u;
      let v225 = v224 >> 2u;
      let v226 = AKL[(v225 * 4u) >> 2u];
      let v227 = bitcast<i32>(v226);
      let v228 = i32(v219);
      let v229 = clamp(v227, 0i, v228);
      let v230 = u32(v229);
      let v231 = min(v221, v230);
      p4 = v231;
    } else {
      p4 = v221;
    }
    if v137 {
      let v232 = i32(v141);
      let v233 = bitcast<i32>(ap[2][0]);
      let v234 = v232 + v233;
      let v235 = v234 + 1i;
      let v236 = max(v235, 0i);
      let v237 = u32(v236);
      let v238 = min(p4, v237);
      p5 = v238;
    } else {
      p5 = p4;
    }
    let v239 = !v142;
    if v239 {
      p6 = 0u;
    } else {
      p6 = p5;
    }
    let v240 = ap[6][2];
    let v241 = ap[6][3];
    let v242 = v125 * v241;
    let v243 = v240 + v242;
    let v244 = ap[7][0];
    let v245 = v122 * v244;
    let v246 = v243 + v245;
    let v247 = ap[7][1];
    let v248 = v141 * v247;
    let v249 = v246 + v248;
    l1_acc = array<f32, 129>();
    p7 = 0u;
    loop {
      let v250 = (p7 < 129u);
      if !(v250) {
        break;
      }
      l1_acc[p7] = 0.0f;
      continuing {
        let v251 = p7 + 1u;
        p7 = v251;
      }
    }
    p8 = bitcast<f32>(const_bits_ff800000);
    p9 = 0.0f;
    p10 = false;
    p11 = v218;
    loop {
      let v252 = (p11 < v221);
      if !(v252) {
        break;
      }
      p66 = v109;
      loop {
        let v253 = (p66 < 2048u);
        if !(v253) {
          break;
        }
        let v254 = p66 / 128u;
        let v255 = p66 % 128u;
        let v256 = p11 + v254;
        let v257 = (v256 < v221);
        if v257 {
          let v258 = ap[1][2];
          let v259 = (v255 < v258);
          p84 = v259;
        } else {
          p84 = v257;
        }
        if p84 {
          let v260 = ap[3][2];
          let v261 = ap[3][3];
          let v262 = v125 * v261;
          let v263 = v260 + v262;
          let v264 = ap[4][0];
          let v265 = v145 * v264;
          let v266 = v263 + v265;
          let v267 = ap[4][1];
          let v268 = v256 * v267;
          let v269 = v266 + v268;
          let v270 = v269 + v255;
          loop {
            v271 = (v131 == 1u);
            if v271 {
              p85 = v271;
            } else {
              let v272 = (v131 == 2u);
              p85 = v272;
            }
            if p85 {
              p87 = 2u;
              break;
            }
            let v273 = (v131 == 6u);
            if v273 {
              p86 = v273;
            } else {
              let v274 = (v131 == 7u);
              p86 = v274;
            }
            if p86 {
              p87 = 1u;
              break;
            }
            let v275 = (v131 == 5u);
            if v275 {
              p87 = 8u;
              break;
            }
            p87 = 4u;
            break;
          }
          loop {
            let v276 = (p87 == 4u);
            if v276 {
              let v277 = v270 * 4u;
              let v278 = v277 >> 2u;
              let v279 = AK[(v278 * 4u) >> 2u];
              p88 = v279;
              break;
            }
            let v280 = (p87 == 2u);
            if v280 {
              let v281 = v270 >> 1u;
              let v282 = v281 * 4u;
              let v283 = v282 >> 2u;
              let v284 = AK[(v283 * 4u) >> 2u];
              let v285 = v270 & 1u;
              let v286 = v285 * 16u;
              let v287 = v286 & 31u;
              let v288 = v284 >> v287;
              let v289 = v288 & 65535u;
              p88 = v289;
              break;
            }
            let v290 = v270 >> 2u;
            let v291 = v290 * 4u;
            let v292 = v291 >> 2u;
            let v293 = AK[(v292 * 4u) >> 2u];
            let v294 = v270 & 3u;
            let v295 = v294 * 8u;
            let v296 = v295 & 31u;
            let v297 = v293 >> v296;
            let v298 = v297 & 255u;
            p88 = v298;
            break;
          }
          loop {
            if v271 {
              loop {
                let v299 = p88 & 32768u;
                let v300 = v299 << 16u;
                let v301 = p88 >> 10u;
                let v302 = v301 & 31u;
                let v303 = p88 & 1023u;
                let v304 = (v302 == 31u);
                if v304 {
                  let v305 = v300 | 2139095040u;
                  let v306 = v303 << 13u;
                  let v307 = v305 | v306;
                  let v308 = bitcast<f32>(v307);
                  p89 = v308;
                  break;
                }
                let v309 = (v302 == 0u);
                if v309 {
                  let v310 = (v303 == 0u);
                  if v310 {
                    let v311 = bitcast<f32>(v300);
                    p89 = v311;
                    break;
                  }
                  let v312 = f32(v303);
                  let v313 = v312 * 5.9604645E-8f;
                  let v314 = bitcast<u32>(v313);
                  let v315 = v314 | v300;
                  let v316 = bitcast<f32>(v315);
                  p89 = v316;
                  break;
                }
                let v317 = v302 + 112u;
                let v318 = v317 << 23u;
                let v319 = v300 | v318;
                let v320 = v303 << 13u;
                let v321 = v319 | v320;
                let v322 = bitcast<f32>(v321);
                p89 = v322;
                break;
              }
              p90 = p89;
              break;
            }
            let v323 = (v131 == 2u);
            if v323 {
              let v324 = p88 << 16u;
              let v325 = bitcast<f32>(v324);
              p90 = v325;
              break;
            }
            let v326 = bitcast<f32>(p88);
            p90 = v326;
            break;
          }
          let v327 = ap[4][2];
          let v328 = ap[4][3];
          let v329 = v125 * v328;
          let v330 = v327 + v329;
          let v331 = ap[5][0];
          let v332 = v145 * v331;
          let v333 = v330 + v332;
          let v334 = ap[5][1];
          let v335 = v256 * v334;
          let v336 = v333 + v335;
          let v337 = v336 + v255;
          loop {
            if v271 {
              p91 = v271;
            } else {
              let v338 = (v131 == 2u);
              p91 = v338;
            }
            if p91 {
              p93 = 2u;
              break;
            }
            let v339 = (v131 == 6u);
            if v339 {
              p92 = v339;
            } else {
              let v340 = (v131 == 7u);
              p92 = v340;
            }
            if p92 {
              p93 = 1u;
              break;
            }
            let v341 = (v131 == 5u);
            if v341 {
              p93 = 8u;
              break;
            }
            p93 = 4u;
            break;
          }
          loop {
            let v342 = (p93 == 4u);
            if v342 {
              let v343 = v337 * 4u;
              let v344 = v343 >> 2u;
              let v345 = AV[(v344 * 4u) >> 2u];
              p94 = v345;
              break;
            }
            let v346 = (p93 == 2u);
            if v346 {
              let v347 = v337 >> 1u;
              let v348 = v347 * 4u;
              let v349 = v348 >> 2u;
              let v350 = AV[(v349 * 4u) >> 2u];
              let v351 = v337 & 1u;
              let v352 = v351 * 16u;
              let v353 = v352 & 31u;
              let v354 = v350 >> v353;
              let v355 = v354 & 65535u;
              p94 = v355;
              break;
            }
            let v356 = v337 >> 2u;
            let v357 = v356 * 4u;
            let v358 = v357 >> 2u;
            let v359 = AV[(v358 * 4u) >> 2u];
            let v360 = v337 & 3u;
            let v361 = v360 * 8u;
            let v362 = v361 & 31u;
            let v363 = v359 >> v362;
            let v364 = v363 & 255u;
            p94 = v364;
            break;
          }
          loop {
            if v271 {
              loop {
                let v365 = p94 & 32768u;
                let v366 = v365 << 16u;
                let v367 = p94 >> 10u;
                let v368 = v367 & 31u;
                let v369 = p94 & 1023u;
                let v370 = (v368 == 31u);
                if v370 {
                  let v371 = v366 | 2139095040u;
                  let v372 = v369 << 13u;
                  let v373 = v371 | v372;
                  let v374 = bitcast<f32>(v373);
                  p95 = v374;
                  break;
                }
                let v375 = (v368 == 0u);
                if v375 {
                  let v376 = (v369 == 0u);
                  if v376 {
                    let v377 = bitcast<f32>(v366);
                    p95 = v377;
                    break;
                  }
                  let v378 = f32(v369);
                  let v379 = v378 * 5.9604645E-8f;
                  let v380 = bitcast<u32>(v379);
                  let v381 = v380 | v366;
                  let v382 = bitcast<f32>(v381);
                  p95 = v382;
                  break;
                }
                let v383 = v368 + 112u;
                let v384 = v383 << 23u;
                let v385 = v366 | v384;
                let v386 = v369 << 13u;
                let v387 = v385 | v386;
                let v388 = bitcast<f32>(v387);
                p95 = v388;
                break;
              }
              p96 = p95;
              break;
            }
            let v389 = (v131 == 2u);
            if v389 {
              let v390 = p94 << 16u;
              let v391 = bitcast<f32>(v390);
              p96 = v391;
              break;
            }
            let v392 = bitcast<f32>(p94);
            p96 = v392;
            break;
          }
          p97 = p90;
          p98 = p96;
        } else {
          p97 = 0.0f;
          p98 = 0.0f;
        }
        Ks[p66] = p97;
        Vs[p66] = p98;
        continuing {
          let v393 = p66 + 64u;
          p66 = v393;
        }
      }
      workgroupBarrier();
      let v394 = (p6 > p11);
      if v394 {
        let v395 = p6 - p11;
        let v396 = min(16u, v395);
        p67 = v396;
      } else {
        p67 = 0u;
      }
      p68 = p8;
      p69 = p9;
      p70 = p10;
      p71 = 0u;
      loop {
        let v397 = (p71 < p67);
        if !(v397) {
          break;
        }
        let v398 = p71 * 128u;
        p72 = 0.0f;
        p73 = 0u;
        loop {
          let v399 = (p73 < 128u);
          if !(v399) {
            break;
          }
          let v400 = l0_qv[p73];
          let v401 = v398 + p73;
          let v402 = Ks[v401];
          let v403 = v400 * v402;
          let v404 = p72 + v403;
          continuing {
            let v405 = p73 + 1u;
            p72 = v404;
            p73 = v405;
          }
        }
        let v406 = bitcast<f32>(ap[1][3]);
        let v407 = p72 * v406;
        if v133 {
          let v408 = v249 + p11;
          let v409 = v408 + p71;
          let v410 = v409 * 4u;
          let v411 = v410 >> 2u;
          let v412 = AM[(v411 * 4u) >> 2u];
          let v413 = bitcast<f32>(v412);
          let v414 = v407 + v413;
          p74 = v414;
        } else {
          p74 = v407;
        }
        let v415 = bitcast<u32>(p74);
        let v416 = v415 & 2139095040u;
        let v417 = (v416 == 2139095040u);
        if v417 {
          let v418 = v415 & 8388607u;
          let v419 = (v418 != 0u);
          p75 = v419;
        } else {
          p75 = v417;
        }
        if p75 {
          p76 = p75;
        } else {
          let v420 = (v415 == 2139095040u);
          p76 = v420;
        }
        if p76 {
          p81 = p68;
          p82 = p69;
          p83 = true;
          continue;
        }
        let v421 = (v415 == 4286578688u);
        if v421 {
          p81 = p68;
          p82 = p69;
          p83 = p70;
          continue;
        }
        let v422 = (p74 > p68);
        if v422 {
          let v423 = p68 - p74;
          let v424 = exp(v423);
          p77 = 0u;
          loop {
            let v425 = (p77 < 128u);
            if !(v425) {
              break;
            }
            let v426 = l1_acc[p77];
            let v427 = v426 * v424;
            l1_acc[p77] = v427;
            continuing {
              let v428 = p77 + 1u;
              p77 = v428;
            }
          }
          let v429 = p69 * v424;
          p78 = p74;
          p79 = v429;
        } else {
          p78 = p68;
          p79 = p69;
        }
        let v430 = p74 - p78;
        let v431 = exp(v430);
        let v432 = p79 + v431;
        p80 = 0u;
        loop {
          let v433 = (p80 < 128u);
          if !(v433) {
            break;
          }
          let v434 = v398 + p80;
          let v435 = Vs[v434];
          let v436 = v431 * v435;
          let v437 = l1_acc[p80];
          let v438 = v437 + v436;
          l1_acc[p80] = v438;
          continuing {
            let v439 = p80 + 1u;
            p80 = v439;
          }
        }
        p81 = p78;
        p82 = v432;
        p83 = p70;
        continuing {
          v440 = p71 + 1u;
          p68 = p81;
          p69 = p82;
          p70 = p83;
          p71 = v440;
        }
      }
      workgroupBarrier();
      continuing {
        let v441 = p11 + 16u;
        p8 = p68;
        p9 = p69;
        p10 = p70;
        p11 = v441;
      }
    }
    if v239 {
      break;
    }
    let v442 = (v129 > 1u);
    if v442 {
      let v443 = v126 * v124;
      let v444 = v443 * v121;
      let v445 = v125 * v121;
      let v446 = v444 + v445;
      let v447 = v446 + v122;
      let v448 = v447 * v115;
      let v449 = v448 + v141;
      let v450 = ap[1][2];
      let v451 = v450 + 2u;
      let v452 = v449 * v451;
      let v453 = v452 * 4u;
      let v454 = v453 >> 2u;
      if p10 {
        p64 = 2143289344u;
      } else {
        let v455 = bitcast<u32>(p8);
        p64 = v455;
      }
      AS[(v454 * 4u) >> 2u] = p64;
      let v456 = v452 + 1u;
      let v457 = v456 * 4u;
      let v458 = v457 >> 2u;
      let v459 = bitcast<u32>(p9);
      AS[(v458 * 4u) >> 2u] = v459;
      p65 = 0u;
      loop {
        let v460 = (p65 < 128u);
        if !(v460) {
          break;
        }
        let v461 = (p65 < v450);
        if v461 {
          let v462 = v452 + 2u;
          let v463 = v462 + p65;
          let v464 = v463 * 4u;
          let v465 = v464 >> 2u;
          let v466 = l1_acc[p65];
          let v467 = bitcast<u32>(v466);
          AS[(v465 * 4u) >> 2u] = v467;
        }
        continuing {
          let v468 = p65 + 1u;
          p65 = v468;
        }
      }
      break;
    }
    let v469 = ap[5][2];
    let v470 = ap[5][3];
    let v471 = v125 * v470;
    let v472 = v469 + v471;
    let v473 = ap[6][0];
    let v474 = v122 * v473;
    let v475 = v472 + v474;
    let v476 = ap[6][1];
    let v477 = v141 * v476;
    let v478 = v475 + v477;
    p12 = 0u;
    loop {
      let v479 = (p12 < 128u);
      if !(v479) {
        break;
      }
      let v480 = ap[1][2];
      let v481 = (p12 < v480);
      if v481 {
        let v482 = v478 + p12;
        let v483 = (v131 == 0u);
        if v483 {
          let v484 = v482 * 4u;
          let v485 = v484 >> 2u;
          let v486 = l1_acc[p12];
          loop {
            if p10 {
              p63 = bitcast<f32>(const_bits_7fc00000);
              break;
            }
            let v487 = (p9 == 0.0f);
            if v487 {
              if v139 {
                p62 = 0.0f;
              } else {
                p62 = bitcast<f32>(const_bits_7fc00000);
              }
              p63 = p62;
              break;
            }
            let v488 = v486 / p9;
            p63 = v488;
            break;
          }
          let v489 = bitcast<u32>(p63);
          atomicStore(&AO[(v485 * 4u) >> 2u], v489);
        } else {
          let v490 = v482 & 1u;
          let v491 = (v490 == 0u);
          if v491 {
            let v492 = p12 + 1u;
            let v493 = (v492 < v480);
            if v493 {
              let v494 = (v492 < 128u);
              p25 = v494;
            } else {
              p25 = v493;
            }
            if p25 {
              let v495 = v482 >> 1u;
              let v496 = v495 * 4u;
              let v497 = v496 >> 2u;
              let v498 = l1_acc[p12];
              loop {
                if p10 {
                  p39 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v499 = (p9 == 0.0f);
                if v499 {
                  if v139 {
                    p38 = 0.0f;
                  } else {
                    p38 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p39 = p38;
                  break;
                }
                let v500 = v498 / p9;
                p39 = v500;
                break;
              }
              loop {
                v501 = (v131 == 1u);
                if v501 {
                  loop {
                    let v502 = bitcast<u32>(p39);
                    let v503 = v502 >> 16u;
                    let v504 = v503 & 32768u;
                    let v505 = v502 & 2147483647u;
                    let v506 = (v505 > 2139095040u);
                    if v506 {
                      let v507 = v504 | 32256u;
                      p48 = v507;
                      break;
                    }
                    let v508 = (v505 >= 1199566848u);
                    if v508 {
                      let v509 = v504 | 31744u;
                      p48 = v509;
                      break;
                    }
                    let v510 = (v505 < 855638017u);
                    if v510 {
                      p48 = v504;
                      break;
                    }
                    let v511 = v505 >> 23u;
                    let v512 = (v511 < 113u);
                    if v512 {
                      let v513 = v505 & 8388607u;
                      let v514 = v513 | 8388608u;
                      let v515 = 126u - v511;
                      let v516 = v515 & 31u;
                      let v517 = v514 >> v516;
                      let v518 = 1u << v516;
                      let v519 = v518 - 1u;
                      let v520 = v514 & v519;
                      let v521 = v515 - 1u;
                      let v522 = v521 & 31u;
                      let v523 = 1u << v522;
                      let v524 = (v520 > v523);
                      if v524 {
                        p46 = v524;
                      } else {
                        let v525 = (v520 == v523);
                        if v525 {
                          let v526 = v517 & 1u;
                          let v527 = (v526 != 0u);
                          p45 = v527;
                        } else {
                          p45 = v525;
                        }
                        p46 = p45;
                      }
                      if p46 {
                        let v528 = v517 + 1u;
                        p47 = v528;
                      } else {
                        p47 = v517;
                      }
                      let v529 = v504 | p47;
                      p48 = v529;
                      break;
                    }
                    let v530 = v505 & 8388607u;
                    let v531 = v511 - 112u;
                    let v532 = v531 << 10u;
                    let v533 = v530 >> 13u;
                    let v534 = v532 | v533;
                    let v535 = v530 & 8191u;
                    let v536 = (v535 > 4096u);
                    if v536 {
                      p43 = v536;
                    } else {
                      let v537 = (v535 == 4096u);
                      if v537 {
                        let v538 = v534 & 1u;
                        let v539 = (v538 != 0u);
                        p42 = v539;
                      } else {
                        p42 = v537;
                      }
                      p43 = p42;
                    }
                    if p43 {
                      let v540 = v534 + 1u;
                      p44 = v540;
                    } else {
                      p44 = v534;
                    }
                    let v541 = v504 | p44;
                    p48 = v541;
                    break;
                  }
                  p49 = p48;
                  break;
                }
                let v542 = (v131 == 2u);
                if v542 {
                  loop {
                    let v543 = bitcast<u32>(p39);
                    let v544 = v543 & 2139095040u;
                    let v545 = (v544 == 2139095040u);
                    if v545 {
                      let v546 = v543 & 8388607u;
                      let v547 = (v546 != 0u);
                      p40 = v547;
                    } else {
                      p40 = v545;
                    }
                    if p40 {
                      let v548 = v543 >> 16u;
                      let v549 = v548 | 64u;
                      let v550 = v549 & 65535u;
                      p41 = v550;
                      break;
                    }
                    let v551 = v543 + 32767u;
                    let v552 = v543 >> 16u;
                    let v553 = v552 & 1u;
                    let v554 = v551 + v553;
                    let v555 = v554 >> 16u;
                    p41 = v555;
                    break;
                  }
                  p49 = p41;
                  break;
                }
                let v556 = bitcast<u32>(p39);
                p49 = v556;
                break;
              }
              let v557 = l1_acc[v492];
              loop {
                if p10 {
                  p51 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v558 = (p9 == 0.0f);
                if v558 {
                  if v139 {
                    p50 = 0.0f;
                  } else {
                    p50 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p51 = p50;
                  break;
                }
                let v559 = v557 / p9;
                p51 = v559;
                break;
              }
              loop {
                if v501 {
                  loop {
                    let v560 = bitcast<u32>(p51);
                    let v561 = v560 >> 16u;
                    let v562 = v561 & 32768u;
                    let v563 = v560 & 2147483647u;
                    let v564 = (v563 > 2139095040u);
                    if v564 {
                      let v565 = v562 | 32256u;
                      p60 = v565;
                      break;
                    }
                    let v566 = (v563 >= 1199566848u);
                    if v566 {
                      let v567 = v562 | 31744u;
                      p60 = v567;
                      break;
                    }
                    let v568 = (v563 < 855638017u);
                    if v568 {
                      p60 = v562;
                      break;
                    }
                    let v569 = v563 >> 23u;
                    let v570 = (v569 < 113u);
                    if v570 {
                      let v571 = v563 & 8388607u;
                      let v572 = v571 | 8388608u;
                      let v573 = 126u - v569;
                      let v574 = v573 & 31u;
                      let v575 = v572 >> v574;
                      let v576 = 1u << v574;
                      let v577 = v576 - 1u;
                      let v578 = v572 & v577;
                      let v579 = v573 - 1u;
                      let v580 = v579 & 31u;
                      let v581 = 1u << v580;
                      let v582 = (v578 > v581);
                      if v582 {
                        p58 = v582;
                      } else {
                        let v583 = (v578 == v581);
                        if v583 {
                          let v584 = v575 & 1u;
                          let v585 = (v584 != 0u);
                          p57 = v585;
                        } else {
                          p57 = v583;
                        }
                        p58 = p57;
                      }
                      if p58 {
                        let v586 = v575 + 1u;
                        p59 = v586;
                      } else {
                        p59 = v575;
                      }
                      let v587 = v562 | p59;
                      p60 = v587;
                      break;
                    }
                    let v588 = v563 & 8388607u;
                    let v589 = v569 - 112u;
                    let v590 = v589 << 10u;
                    let v591 = v588 >> 13u;
                    let v592 = v590 | v591;
                    let v593 = v588 & 8191u;
                    let v594 = (v593 > 4096u);
                    if v594 {
                      p55 = v594;
                    } else {
                      let v595 = (v593 == 4096u);
                      if v595 {
                        let v596 = v592 & 1u;
                        let v597 = (v596 != 0u);
                        p54 = v597;
                      } else {
                        p54 = v595;
                      }
                      p55 = p54;
                    }
                    if p55 {
                      let v598 = v592 + 1u;
                      p56 = v598;
                    } else {
                      p56 = v592;
                    }
                    let v599 = v562 | p56;
                    p60 = v599;
                    break;
                  }
                  p61 = p60;
                  break;
                }
                let v600 = (v131 == 2u);
                if v600 {
                  loop {
                    let v601 = bitcast<u32>(p51);
                    let v602 = v601 & 2139095040u;
                    let v603 = (v602 == 2139095040u);
                    if v603 {
                      let v604 = v601 & 8388607u;
                      let v605 = (v604 != 0u);
                      p52 = v605;
                    } else {
                      p52 = v603;
                    }
                    if p52 {
                      let v606 = v601 >> 16u;
                      let v607 = v606 | 64u;
                      let v608 = v607 & 65535u;
                      p53 = v608;
                      break;
                    }
                    let v609 = v601 + 32767u;
                    let v610 = v601 >> 16u;
                    let v611 = v610 & 1u;
                    let v612 = v609 + v611;
                    let v613 = v612 >> 16u;
                    p53 = v613;
                    break;
                  }
                  p61 = p53;
                  break;
                }
                let v614 = bitcast<u32>(p51);
                p61 = v614;
                break;
              }
              let v615 = p61 << 16u;
              let v616 = p49 | v615;
              atomicStore(&AO[(v497 * 4u) >> 2u], v616);
            } else {
              let v617 = l1_acc[p12];
              loop {
                if p10 {
                  p27 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v618 = (p9 == 0.0f);
                if v618 {
                  if v139 {
                    p26 = 0.0f;
                  } else {
                    p26 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p27 = p26;
                  break;
                }
                let v619 = v617 / p9;
                p27 = v619;
                break;
              }
              loop {
                let v620 = (v131 == 1u);
                if v620 {
                  loop {
                    let v621 = bitcast<u32>(p27);
                    let v622 = v621 >> 16u;
                    let v623 = v622 & 32768u;
                    let v624 = v621 & 2147483647u;
                    let v625 = (v624 > 2139095040u);
                    if v625 {
                      let v626 = v623 | 32256u;
                      p36 = v626;
                      break;
                    }
                    let v627 = (v624 >= 1199566848u);
                    if v627 {
                      let v628 = v623 | 31744u;
                      p36 = v628;
                      break;
                    }
                    let v629 = (v624 < 855638017u);
                    if v629 {
                      p36 = v623;
                      break;
                    }
                    let v630 = v624 >> 23u;
                    let v631 = (v630 < 113u);
                    if v631 {
                      let v632 = v624 & 8388607u;
                      let v633 = v632 | 8388608u;
                      let v634 = 126u - v630;
                      let v635 = v634 & 31u;
                      let v636 = v633 >> v635;
                      let v637 = 1u << v635;
                      let v638 = v637 - 1u;
                      let v639 = v633 & v638;
                      let v640 = v634 - 1u;
                      let v641 = v640 & 31u;
                      let v642 = 1u << v641;
                      let v643 = (v639 > v642);
                      if v643 {
                        p34 = v643;
                      } else {
                        let v644 = (v639 == v642);
                        if v644 {
                          let v645 = v636 & 1u;
                          let v646 = (v645 != 0u);
                          p33 = v646;
                        } else {
                          p33 = v644;
                        }
                        p34 = p33;
                      }
                      if p34 {
                        let v647 = v636 + 1u;
                        p35 = v647;
                      } else {
                        p35 = v636;
                      }
                      let v648 = v623 | p35;
                      p36 = v648;
                      break;
                    }
                    let v649 = v624 & 8388607u;
                    let v650 = v630 - 112u;
                    let v651 = v650 << 10u;
                    let v652 = v649 >> 13u;
                    let v653 = v651 | v652;
                    let v654 = v649 & 8191u;
                    let v655 = (v654 > 4096u);
                    if v655 {
                      p31 = v655;
                    } else {
                      let v656 = (v654 == 4096u);
                      if v656 {
                        let v657 = v653 & 1u;
                        let v658 = (v657 != 0u);
                        p30 = v658;
                      } else {
                        p30 = v656;
                      }
                      p31 = p30;
                    }
                    if p31 {
                      let v659 = v653 + 1u;
                      p32 = v659;
                    } else {
                      p32 = v653;
                    }
                    let v660 = v623 | p32;
                    p36 = v660;
                    break;
                  }
                  p37 = p36;
                  break;
                }
                let v661 = (v131 == 2u);
                if v661 {
                  loop {
                    let v662 = bitcast<u32>(p27);
                    let v663 = v662 & 2139095040u;
                    let v664 = (v663 == 2139095040u);
                    if v664 {
                      let v665 = v662 & 8388607u;
                      let v666 = (v665 != 0u);
                      p28 = v666;
                    } else {
                      p28 = v664;
                    }
                    if p28 {
                      let v667 = v662 >> 16u;
                      let v668 = v667 | 64u;
                      let v669 = v668 & 65535u;
                      p29 = v669;
                      break;
                    }
                    let v670 = v662 + 32767u;
                    let v671 = v662 >> 16u;
                    let v672 = v671 & 1u;
                    let v673 = v670 + v672;
                    let v674 = v673 >> 16u;
                    p29 = v674;
                    break;
                  }
                  p37 = p29;
                  break;
                }
                let v675 = bitcast<u32>(p27);
                p37 = v675;
                break;
              }
              let v676 = v490 * 16u;
              let v677 = v482 >> 1u;
              let v678 = v677 * 4u;
              let v679 = v678 >> 2u;
              let v680 = v676 & 31u;
              let v681 = 65535u << v680;
              let v682 = ~v681;
              let v683 = atomicAnd(&AO[(v679 * 4u) >> 2u], v682);
              let v684 = p37 & 65535u;
              let v685 = v684 << v680;
              let v686 = atomicOr(&AO[(v679 * 4u) >> 2u], v685);
            }
          } else {
            let v687 = (p12 == 0u);
            if v687 {
              let v688 = l1_acc[p12];
              loop {
                if p10 {
                  p14 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v689 = (p9 == 0.0f);
                if v689 {
                  if v139 {
                    p13 = 0.0f;
                  } else {
                    p13 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p14 = p13;
                  break;
                }
                let v690 = v688 / p9;
                p14 = v690;
                break;
              }
              loop {
                let v691 = (v131 == 1u);
                if v691 {
                  loop {
                    let v692 = bitcast<u32>(p14);
                    let v693 = v692 >> 16u;
                    let v694 = v693 & 32768u;
                    let v695 = v692 & 2147483647u;
                    let v696 = (v695 > 2139095040u);
                    if v696 {
                      let v697 = v694 | 32256u;
                      p23 = v697;
                      break;
                    }
                    let v698 = (v695 >= 1199566848u);
                    if v698 {
                      let v699 = v694 | 31744u;
                      p23 = v699;
                      break;
                    }
                    let v700 = (v695 < 855638017u);
                    if v700 {
                      p23 = v694;
                      break;
                    }
                    let v701 = v695 >> 23u;
                    let v702 = (v701 < 113u);
                    if v702 {
                      let v703 = v695 & 8388607u;
                      let v704 = v703 | 8388608u;
                      let v705 = 126u - v701;
                      let v706 = v705 & 31u;
                      let v707 = v704 >> v706;
                      let v708 = 1u << v706;
                      let v709 = v708 - 1u;
                      let v710 = v704 & v709;
                      let v711 = v705 - 1u;
                      let v712 = v711 & 31u;
                      let v713 = 1u << v712;
                      let v714 = (v710 > v713);
                      if v714 {
                        p21 = v714;
                      } else {
                        let v715 = (v710 == v713);
                        if v715 {
                          let v716 = v707 & 1u;
                          let v717 = (v716 != 0u);
                          p20 = v717;
                        } else {
                          p20 = v715;
                        }
                        p21 = p20;
                      }
                      if p21 {
                        let v718 = v707 + 1u;
                        p22 = v718;
                      } else {
                        p22 = v707;
                      }
                      let v719 = v694 | p22;
                      p23 = v719;
                      break;
                    }
                    let v720 = v695 & 8388607u;
                    let v721 = v701 - 112u;
                    let v722 = v721 << 10u;
                    let v723 = v720 >> 13u;
                    let v724 = v722 | v723;
                    let v725 = v720 & 8191u;
                    let v726 = (v725 > 4096u);
                    if v726 {
                      p18 = v726;
                    } else {
                      let v727 = (v725 == 4096u);
                      if v727 {
                        let v728 = v724 & 1u;
                        let v729 = (v728 != 0u);
                        p17 = v729;
                      } else {
                        p17 = v727;
                      }
                      p18 = p17;
                    }
                    if p18 {
                      let v730 = v724 + 1u;
                      p19 = v730;
                    } else {
                      p19 = v724;
                    }
                    let v731 = v694 | p19;
                    p23 = v731;
                    break;
                  }
                  p24 = p23;
                  break;
                }
                let v732 = (v131 == 2u);
                if v732 {
                  loop {
                    let v733 = bitcast<u32>(p14);
                    let v734 = v733 & 2139095040u;
                    let v735 = (v734 == 2139095040u);
                    if v735 {
                      let v736 = v733 & 8388607u;
                      let v737 = (v736 != 0u);
                      p15 = v737;
                    } else {
                      p15 = v735;
                    }
                    if p15 {
                      let v738 = v733 >> 16u;
                      let v739 = v738 | 64u;
                      let v740 = v739 & 65535u;
                      p16 = v740;
                      break;
                    }
                    let v741 = v733 + 32767u;
                    let v742 = v733 >> 16u;
                    let v743 = v742 & 1u;
                    let v744 = v741 + v743;
                    let v745 = v744 >> 16u;
                    p16 = v745;
                    break;
                  }
                  p24 = p16;
                  break;
                }
                let v746 = bitcast<u32>(p14);
                p24 = v746;
                break;
              }
              let v747 = v490 * 16u;
              let v748 = v482 >> 1u;
              let v749 = v748 * 4u;
              let v750 = v749 >> 2u;
              let v751 = v747 & 31u;
              let v752 = 65535u << v751;
              let v753 = ~v752;
              let v754 = atomicAnd(&AO[(v750 * 4u) >> 2u], v753);
              let v755 = p24 & 65535u;
              let v756 = v755 << v751;
              let v757 = atomicOr(&AO[(v750 * 4u) >> 2u], v756);
            }
          }
        }
      }
      continuing {
        let v758 = p12 + 1u;
        p12 = v758;
      }
    }
    break;
  }
  return;
}
