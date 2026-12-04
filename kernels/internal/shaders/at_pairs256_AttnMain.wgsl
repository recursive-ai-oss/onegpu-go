enable subgroups;
diagnostic(off, subgroup_uniformity);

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
fn AttnMain(@builtin(workgroup_id) a_AttnMain_gid: vec3<u32>, @builtin(local_invocation_id) a_AttnMain_tid: vec3<u32>, @builtin(subgroup_invocation_id) a_gl_SubgroupInvocationID: u32) {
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
  var p15: f32;
  var p16: bool;
  var p17: u32;
  var p18: bool;
  var p19: bool;
  var p20: u32;
  var p21: bool;
  var p22: bool;
  var p23: u32;
  var p24: u32;
  var p25: u32;
  var p26: bool;
  var p27: f32;
  var p28: f32;
  var p29: f32;
  var p30: bool;
  var p31: u32;
  var p32: bool;
  var p33: bool;
  var p34: u32;
  var p35: bool;
  var p36: bool;
  var p37: u32;
  var p38: u32;
  var p39: u32;
  var p40: f32;
  var p41: f32;
  var p42: f32;
  var p43: bool;
  var p44: u32;
  var p45: bool;
  var p46: bool;
  var p47: u32;
  var p48: bool;
  var p49: bool;
  var p50: u32;
  var p51: u32;
  var p52: u32;
  var p53: f32;
  var p54: f32;
  var p55: f32;
  var p56: bool;
  var p57: u32;
  var p58: bool;
  var p59: bool;
  var p60: u32;
  var p61: bool;
  var p62: bool;
  var p63: u32;
  var p64: u32;
  var p65: u32;
  var p66: f32;
  var p67: f32;
  var p68: f32;
  var p69: u32;
  var p70: u32;
  var p71: u32;
  var p72: u32;
  var p73: f32;
  var p74: f32;
  var p75: bool;
  var p76: u32;
  var p77: f32;
  var p78: u32;
  var p79: f32;
  var p80: bool;
  var p81: bool;
  var p82: u32;
  var p83: f32;
  var p84: f32;
  var p85: u32;
  var p86: f32;
  var p87: f32;
  var p88: bool;
  var p89: bool;
  var p90: bool;
  var p91: bool;
  var p92: u32;
  var p93: u32;
  var p94: f32;
  var p95: f32;
  var p96: bool;
  var p97: bool;
  var p98: u32;
  var p99: u32;
  var p100: f32;
  var p101: f32;
  var p102: f32;
  var p103: f32;
  var p104: bool;
  var p105: bool;
  var p106: bool;
  var p107: u32;
  var p108: u32;
  var p109: f32;
  var p110: f32;
  var p111: f32;
  var v170: bool;
  var v281: bool;
  var v455: u32;
  var v522: bool;
  let v111 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v111;
  let v112 = a_AttnMain_gid;
  let v113 = a_AttnMain_tid;
  loop {
    let v114 = v113[0];
    let v115 = v112[1];
    let v116 = ap[7][3];
    let v117 = v115 * v116;
    let v118 = v112[0];
    let v119 = v117 + v118;
    let v120 = ap[1][0];
    let v121 = v120 + 32u;
    let v122 = v121 - 1u;
    let v123 = v122 / 32u;
    let v124 = v119 % v123;
    let v125 = v119 / v123;
    let v126 = ap[0][2];
    let v127 = v125 % v126;
    let v128 = v125 / v126;
    let v129 = ap[0][1];
    let v130 = v128 % v129;
    let v131 = v128 / v129;
    let v132 = ap[0][0];
    let v133 = v132 >> 8u;
    let v134 = v133 & 255u;
    let v135 = (v131 >= v134);
    if v135 {
      break;
    }
    let v136 = v132 & 3u;
    let v137 = v132 & 4u;
    let v138 = (v137 != 0u);
    let v139 = v132 & 8u;
    let v140 = (v139 != 0u);
    let v141 = v132 & 16u;
    let v142 = (v141 != 0u);
    let v143 = v132 & 32u;
    let v144 = (v143 != 0u);
    let v145 = v114 & 1u;
    let v146 = v124 * 32u;
    let v147 = v114 >> 1u;
    let v148 = v146 + v147;
    let v149 = (v148 < v120);
    let v150 = v145 * 128u;
    let v151 = ap[0][3];
    let v152 = v126 / v151;
    let v153 = v127 / v152;
    l0_qv = array<f32, 128>();
    let v154 = ap[2][2];
    let v155 = ap[2][3];
    let v156 = v130 * v155;
    let v157 = v154 + v156;
    let v158 = ap[3][0];
    let v159 = v127 * v158;
    let v160 = v157 + v159;
    let v161 = ap[3][1];
    let v162 = v148 * v161;
    let v163 = v160 + v162;
    p3 = 0u;
    loop {
      let v164 = (p3 < 128u);
      if !(v164) {
        break;
      }
      if v149 {
        let v165 = v150 + p3;
        let v166 = ap[1][2];
        let v167 = (v165 < v166);
        p104 = v167;
      } else {
        p104 = v149;
      }
      if p104 {
        let v168 = v163 + v150;
        let v169 = v168 + p3;
        loop {
          v170 = (v136 == 1u);
          if v170 {
            p105 = v170;
          } else {
            let v171 = (v136 == 2u);
            p105 = v171;
          }
          if p105 {
            p107 = 2u;
            break;
          }
          let v172 = (v136 == 6u);
          if v172 {
            p106 = v172;
          } else {
            let v173 = (v136 == 7u);
            p106 = v173;
          }
          if p106 {
            p107 = 1u;
            break;
          }
          let v174 = (v136 == 5u);
          if v174 {
            p107 = 8u;
            break;
          }
          p107 = 4u;
          break;
        }
        loop {
          let v175 = (p107 == 4u);
          if v175 {
            let v176 = v169 * 4u;
            let v177 = v176 >> 2u;
            let v178 = AQ[(v177 * 4u) >> 2u];
            p108 = v178;
            break;
          }
          let v179 = (p107 == 2u);
          if v179 {
            let v180 = v169 >> 1u;
            let v181 = v180 * 4u;
            let v182 = v181 >> 2u;
            let v183 = AQ[(v182 * 4u) >> 2u];
            let v184 = v169 & 1u;
            let v185 = v184 * 16u;
            let v186 = v185 & 31u;
            let v187 = v183 >> v186;
            let v188 = v187 & 65535u;
            p108 = v188;
            break;
          }
          let v189 = v169 >> 2u;
          let v190 = v189 * 4u;
          let v191 = v190 >> 2u;
          let v192 = AQ[(v191 * 4u) >> 2u];
          let v193 = v169 & 3u;
          let v194 = v193 * 8u;
          let v195 = v194 & 31u;
          let v196 = v192 >> v195;
          let v197 = v196 & 255u;
          p108 = v197;
          break;
        }
        loop {
          if v170 {
            loop {
              let v198 = p108 & 32768u;
              let v199 = v198 << 16u;
              let v200 = p108 >> 10u;
              let v201 = v200 & 31u;
              let v202 = p108 & 1023u;
              let v203 = (v201 == 31u);
              if v203 {
                let v204 = v199 | 2139095040u;
                let v205 = v202 << 13u;
                let v206 = v204 | v205;
                let v207 = bitcast<f32>(v206);
                p109 = v207;
                break;
              }
              let v208 = (v201 == 0u);
              if v208 {
                let v209 = (v202 == 0u);
                if v209 {
                  let v210 = bitcast<f32>(v199);
                  p109 = v210;
                  break;
                }
                let v211 = f32(v202);
                let v212 = v211 * 5.9604645E-8f;
                let v213 = bitcast<u32>(v212);
                let v214 = v213 | v199;
                let v215 = bitcast<f32>(v214);
                p109 = v215;
                break;
              }
              let v216 = v201 + 112u;
              let v217 = v216 << 23u;
              let v218 = v199 | v217;
              let v219 = v202 << 13u;
              let v220 = v218 | v219;
              let v221 = bitcast<f32>(v220);
              p109 = v221;
              break;
            }
            p110 = p109;
            break;
          }
          let v222 = (v136 == 2u);
          if v222 {
            let v223 = p108 << 16u;
            let v224 = bitcast<f32>(v223);
            p110 = v224;
            break;
          }
          let v225 = bitcast<f32>(p108);
          p110 = v225;
          break;
        }
        p111 = p110;
      } else {
        p111 = 0.0f;
      }
      l0_qv[p3] = p111;
      continuing {
        let v226 = p3 + 1u;
        p3 = v226;
      }
    }
    let v227 = ap[7][2];
    let v228 = v131 * v227;
    let v229 = ap[1][1];
    let v230 = v228 + v227;
    let v231 = min(v229, v230);
    if v140 {
      let v232 = ap[2][1];
      let v233 = v232 + v130;
      let v234 = v233 * 4u;
      let v235 = v234 >> 2u;
      let v236 = AKL[(v235 * 4u) >> 2u];
      let v237 = bitcast<i32>(v236);
      let v238 = i32(v229);
      let v239 = clamp(v237, 0i, v238);
      let v240 = u32(v239);
      let v241 = min(v231, v240);
      p4 = v241;
    } else {
      p4 = v231;
    }
    if v142 {
      let v242 = i32(v148);
      let v243 = bitcast<i32>(ap[2][0]);
      let v244 = v242 + v243;
      let v245 = v244 + 1i;
      let v246 = max(v245, 0i);
      let v247 = u32(v246);
      let v248 = min(p4, v247);
      p5 = v248;
    } else {
      p5 = p4;
    }
    let v249 = !v149;
    if v249 {
      p6 = 0u;
    } else {
      p6 = p5;
    }
    let v250 = ap[6][2];
    let v251 = ap[6][3];
    let v252 = v130 * v251;
    let v253 = v250 + v252;
    let v254 = ap[7][0];
    let v255 = v127 * v254;
    let v256 = v253 + v255;
    let v257 = ap[7][1];
    let v258 = v148 * v257;
    let v259 = v256 + v258;
    l1_acc = array<f32, 129>();
    p7 = 0u;
    loop {
      let v260 = (p7 < 129u);
      if !(v260) {
        break;
      }
      l1_acc[p7] = 0.0f;
      continuing {
        let v261 = p7 + 1u;
        p7 = v261;
      }
    }
    p8 = bitcast<f32>(const_bits_ff800000);
    p9 = 0.0f;
    p10 = false;
    p11 = v228;
    loop {
      let v262 = (p11 < v231);
      if !(v262) {
        break;
      }
      p71 = v114;
      loop {
        let v263 = (p71 < 2048u);
        if !(v263) {
          break;
        }
        let v264 = p71 / 256u;
        let v265 = p71 % 256u;
        let v266 = p11 + v264;
        let v267 = (v266 < v231);
        if v267 {
          let v268 = ap[1][2];
          let v269 = (v265 < v268);
          p89 = v269;
        } else {
          p89 = v267;
        }
        if p89 {
          let v270 = ap[3][2];
          let v271 = ap[3][3];
          let v272 = v130 * v271;
          let v273 = v270 + v272;
          let v274 = ap[4][0];
          let v275 = v153 * v274;
          let v276 = v273 + v275;
          let v277 = ap[4][1];
          let v278 = v266 * v277;
          let v279 = v276 + v278;
          let v280 = v279 + v265;
          loop {
            v281 = (v136 == 1u);
            if v281 {
              p90 = v281;
            } else {
              let v282 = (v136 == 2u);
              p90 = v282;
            }
            if p90 {
              p92 = 2u;
              break;
            }
            let v283 = (v136 == 6u);
            if v283 {
              p91 = v283;
            } else {
              let v284 = (v136 == 7u);
              p91 = v284;
            }
            if p91 {
              p92 = 1u;
              break;
            }
            let v285 = (v136 == 5u);
            if v285 {
              p92 = 8u;
              break;
            }
            p92 = 4u;
            break;
          }
          loop {
            let v286 = (p92 == 4u);
            if v286 {
              let v287 = v280 * 4u;
              let v288 = v287 >> 2u;
              let v289 = AK[(v288 * 4u) >> 2u];
              p93 = v289;
              break;
            }
            let v290 = (p92 == 2u);
            if v290 {
              let v291 = v280 >> 1u;
              let v292 = v291 * 4u;
              let v293 = v292 >> 2u;
              let v294 = AK[(v293 * 4u) >> 2u];
              let v295 = v280 & 1u;
              let v296 = v295 * 16u;
              let v297 = v296 & 31u;
              let v298 = v294 >> v297;
              let v299 = v298 & 65535u;
              p93 = v299;
              break;
            }
            let v300 = v280 >> 2u;
            let v301 = v300 * 4u;
            let v302 = v301 >> 2u;
            let v303 = AK[(v302 * 4u) >> 2u];
            let v304 = v280 & 3u;
            let v305 = v304 * 8u;
            let v306 = v305 & 31u;
            let v307 = v303 >> v306;
            let v308 = v307 & 255u;
            p93 = v308;
            break;
          }
          loop {
            if v281 {
              loop {
                let v309 = p93 & 32768u;
                let v310 = v309 << 16u;
                let v311 = p93 >> 10u;
                let v312 = v311 & 31u;
                let v313 = p93 & 1023u;
                let v314 = (v312 == 31u);
                if v314 {
                  let v315 = v310 | 2139095040u;
                  let v316 = v313 << 13u;
                  let v317 = v315 | v316;
                  let v318 = bitcast<f32>(v317);
                  p94 = v318;
                  break;
                }
                let v319 = (v312 == 0u);
                if v319 {
                  let v320 = (v313 == 0u);
                  if v320 {
                    let v321 = bitcast<f32>(v310);
                    p94 = v321;
                    break;
                  }
                  let v322 = f32(v313);
                  let v323 = v322 * 5.9604645E-8f;
                  let v324 = bitcast<u32>(v323);
                  let v325 = v324 | v310;
                  let v326 = bitcast<f32>(v325);
                  p94 = v326;
                  break;
                }
                let v327 = v312 + 112u;
                let v328 = v327 << 23u;
                let v329 = v310 | v328;
                let v330 = v313 << 13u;
                let v331 = v329 | v330;
                let v332 = bitcast<f32>(v331);
                p94 = v332;
                break;
              }
              p95 = p94;
              break;
            }
            let v333 = (v136 == 2u);
            if v333 {
              let v334 = p93 << 16u;
              let v335 = bitcast<f32>(v334);
              p95 = v335;
              break;
            }
            let v336 = bitcast<f32>(p93);
            p95 = v336;
            break;
          }
          let v337 = ap[4][2];
          let v338 = ap[4][3];
          let v339 = v130 * v338;
          let v340 = v337 + v339;
          let v341 = ap[5][0];
          let v342 = v153 * v341;
          let v343 = v340 + v342;
          let v344 = ap[5][1];
          let v345 = v266 * v344;
          let v346 = v343 + v345;
          let v347 = v346 + v265;
          loop {
            if v281 {
              p96 = v281;
            } else {
              let v348 = (v136 == 2u);
              p96 = v348;
            }
            if p96 {
              p98 = 2u;
              break;
            }
            let v349 = (v136 == 6u);
            if v349 {
              p97 = v349;
            } else {
              let v350 = (v136 == 7u);
              p97 = v350;
            }
            if p97 {
              p98 = 1u;
              break;
            }
            let v351 = (v136 == 5u);
            if v351 {
              p98 = 8u;
              break;
            }
            p98 = 4u;
            break;
          }
          loop {
            let v352 = (p98 == 4u);
            if v352 {
              let v353 = v347 * 4u;
              let v354 = v353 >> 2u;
              let v355 = AV[(v354 * 4u) >> 2u];
              p99 = v355;
              break;
            }
            let v356 = (p98 == 2u);
            if v356 {
              let v357 = v347 >> 1u;
              let v358 = v357 * 4u;
              let v359 = v358 >> 2u;
              let v360 = AV[(v359 * 4u) >> 2u];
              let v361 = v347 & 1u;
              let v362 = v361 * 16u;
              let v363 = v362 & 31u;
              let v364 = v360 >> v363;
              let v365 = v364 & 65535u;
              p99 = v365;
              break;
            }
            let v366 = v347 >> 2u;
            let v367 = v366 * 4u;
            let v368 = v367 >> 2u;
            let v369 = AV[(v368 * 4u) >> 2u];
            let v370 = v347 & 3u;
            let v371 = v370 * 8u;
            let v372 = v371 & 31u;
            let v373 = v369 >> v372;
            let v374 = v373 & 255u;
            p99 = v374;
            break;
          }
          loop {
            if v281 {
              loop {
                let v375 = p99 & 32768u;
                let v376 = v375 << 16u;
                let v377 = p99 >> 10u;
                let v378 = v377 & 31u;
                let v379 = p99 & 1023u;
                let v380 = (v378 == 31u);
                if v380 {
                  let v381 = v376 | 2139095040u;
                  let v382 = v379 << 13u;
                  let v383 = v381 | v382;
                  let v384 = bitcast<f32>(v383);
                  p100 = v384;
                  break;
                }
                let v385 = (v378 == 0u);
                if v385 {
                  let v386 = (v379 == 0u);
                  if v386 {
                    let v387 = bitcast<f32>(v376);
                    p100 = v387;
                    break;
                  }
                  let v388 = f32(v379);
                  let v389 = v388 * 5.9604645E-8f;
                  let v390 = bitcast<u32>(v389);
                  let v391 = v390 | v376;
                  let v392 = bitcast<f32>(v391);
                  p100 = v392;
                  break;
                }
                let v393 = v378 + 112u;
                let v394 = v393 << 23u;
                let v395 = v376 | v394;
                let v396 = v379 << 13u;
                let v397 = v395 | v396;
                let v398 = bitcast<f32>(v397);
                p100 = v398;
                break;
              }
              p101 = p100;
              break;
            }
            let v399 = (v136 == 2u);
            if v399 {
              let v400 = p99 << 16u;
              let v401 = bitcast<f32>(v400);
              p101 = v401;
              break;
            }
            let v402 = bitcast<f32>(p99);
            p101 = v402;
            break;
          }
          p102 = p95;
          p103 = p101;
        } else {
          p102 = 0.0f;
          p103 = 0.0f;
        }
        Ks[p71] = p102;
        Vs[p71] = p103;
        continuing {
          let v403 = p71 + 64u;
          p71 = v403;
        }
      }
      workgroupBarrier();
      let v404 = (p6 > p11);
      if v404 {
        let v405 = p6 - p11;
        let v406 = min(8u, v405);
        p72 = v406;
      } else {
        p72 = 0u;
      }
      p73 = p8;
      p74 = p9;
      p75 = p10;
      p76 = 0u;
      loop {
        let v407 = (p76 < p72);
        if !(v407) {
          break;
        }
        let v408 = p76 * 256u;
        let v409 = v408 + v150;
        p77 = 0.0f;
        p78 = 0u;
        loop {
          let v410 = (p78 < 128u);
          if !(v410) {
            break;
          }
          let v411 = l0_qv[p78];
          let v412 = v409 + p78;
          let v413 = Ks[v412];
          let v414 = v411 * v413;
          let v415 = p77 + v414;
          continuing {
            let v416 = p78 + 1u;
            p77 = v415;
            p78 = v416;
          }
        }
        let v417 = a_gl_SubgroupInvocationID;
        let v418 = v417 ^ 1u;
        let v419 = subgroupShuffle(p77, v418);
        let v420 = p77 + v419;
        let v421 = bitcast<f32>(ap[1][3]);
        let v422 = v420 * v421;
        if v138 {
          let v423 = v259 + p11;
          let v424 = v423 + p76;
          let v425 = v424 * 4u;
          let v426 = v425 >> 2u;
          let v427 = AM[(v426 * 4u) >> 2u];
          let v428 = bitcast<f32>(v427);
          let v429 = v422 + v428;
          p79 = v429;
        } else {
          p79 = v422;
        }
        let v430 = bitcast<u32>(p79);
        let v431 = v430 & 2139095040u;
        let v432 = (v431 == 2139095040u);
        if v432 {
          let v433 = v430 & 8388607u;
          let v434 = (v433 != 0u);
          p80 = v434;
        } else {
          p80 = v432;
        }
        if p80 {
          p81 = p80;
        } else {
          let v435 = (v430 == 2139095040u);
          p81 = v435;
        }
        if p81 {
          p86 = p73;
          p87 = p74;
          p88 = true;
          continue;
        }
        let v436 = (v430 == 4286578688u);
        if v436 {
          p86 = p73;
          p87 = p74;
          p88 = p75;
          continue;
        }
        let v437 = (p79 > p73);
        if v437 {
          let v438 = p73 - p79;
          let v439 = exp(v438);
          p82 = 0u;
          loop {
            let v440 = (p82 < 128u);
            if !(v440) {
              break;
            }
            let v441 = l1_acc[p82];
            let v442 = v441 * v439;
            l1_acc[p82] = v442;
            continuing {
              let v443 = p82 + 1u;
              p82 = v443;
            }
          }
          let v444 = p74 * v439;
          p83 = p79;
          p84 = v444;
        } else {
          p83 = p73;
          p84 = p74;
        }
        let v445 = p79 - p83;
        let v446 = exp(v445);
        let v447 = p84 + v446;
        p85 = 0u;
        loop {
          let v448 = (p85 < 128u);
          if !(v448) {
            break;
          }
          let v449 = v409 + p85;
          let v450 = Vs[v449];
          let v451 = v446 * v450;
          let v452 = l1_acc[p85];
          let v453 = v452 + v451;
          l1_acc[p85] = v453;
          continuing {
            let v454 = p85 + 1u;
            p85 = v454;
          }
        }
        p86 = p83;
        p87 = v447;
        p88 = p75;
        continuing {
          v455 = p76 + 1u;
          p73 = p86;
          p74 = p87;
          p75 = p88;
          p76 = v455;
        }
      }
      workgroupBarrier();
      continuing {
        let v456 = p11 + 8u;
        p8 = p73;
        p9 = p74;
        p10 = p75;
        p11 = v456;
      }
    }
    if v249 {
      break;
    }
    let v457 = (v134 > 1u);
    if v457 {
      let v458 = v131 * v129;
      let v459 = v458 * v126;
      let v460 = v130 * v126;
      let v461 = v459 + v460;
      let v462 = v461 + v127;
      let v463 = v462 * v120;
      let v464 = v463 + v148;
      let v465 = ap[1][2];
      let v466 = v465 + 2u;
      let v467 = v464 * v466;
      let v468 = (v145 == 0u);
      if v468 {
        let v469 = v467 * 4u;
        let v470 = v469 >> 2u;
        if p10 {
          p69 = 2143289344u;
        } else {
          let v471 = bitcast<u32>(p8);
          p69 = v471;
        }
        AS[(v470 * 4u) >> 2u] = p69;
        let v472 = v467 + 1u;
        let v473 = v472 * 4u;
        let v474 = v473 >> 2u;
        let v475 = bitcast<u32>(p9);
        AS[(v474 * 4u) >> 2u] = v475;
      }
      p70 = 0u;
      loop {
        let v476 = (p70 < 128u);
        if !(v476) {
          break;
        }
        let v477 = v150 + p70;
        let v478 = (v477 < v465);
        if v478 {
          let v479 = v467 + 2u;
          let v480 = v479 + v150;
          let v481 = v480 + p70;
          let v482 = v481 * 4u;
          let v483 = v482 >> 2u;
          let v484 = l1_acc[p70];
          let v485 = bitcast<u32>(v484);
          AS[(v483 * 4u) >> 2u] = v485;
        }
        continuing {
          let v486 = p70 + 1u;
          p70 = v486;
        }
      }
      break;
    }
    let v487 = ap[5][2];
    let v488 = ap[5][3];
    let v489 = v130 * v488;
    let v490 = v487 + v489;
    let v491 = ap[6][0];
    let v492 = v127 * v491;
    let v493 = v490 + v492;
    let v494 = ap[6][1];
    let v495 = v148 * v494;
    let v496 = v493 + v495;
    let v497 = v496 + v150;
    p12 = 0u;
    loop {
      let v498 = (p12 < 128u);
      if !(v498) {
        break;
      }
      let v499 = v150 + p12;
      let v500 = ap[1][2];
      let v501 = (v499 < v500);
      if v501 {
        let v502 = v497 + p12;
        let v503 = (v136 == 0u);
        if v503 {
          let v504 = v502 * 4u;
          let v505 = v504 >> 2u;
          if p10 {
            p68 = bitcast<f32>(const_bits_7fc00000);
          } else {
            let v506 = (p9 == 0.0f);
            if v506 {
              if v144 {
                p66 = 0.0f;
              } else {
                p66 = bitcast<f32>(const_bits_7fc00000);
              }
              p67 = p66;
            } else {
              let v507 = l1_acc[p12];
              let v508 = v507 / p9;
              p67 = v508;
            }
            p68 = p67;
          }
          let v509 = bitcast<u32>(p68);
          atomicStore(&AO[(v505 * 4u) >> 2u], v509);
        } else {
          let v510 = v502 & 1u;
          let v511 = (v510 == 0u);
          if v511 {
            let v512 = v499 + 1u;
            let v513 = (v512 < v500);
            if v513 {
              let v514 = p12 + 1u;
              let v515 = (v514 < 128u);
              p26 = v515;
            } else {
              p26 = v513;
            }
            if p26 {
              let v516 = v502 >> 1u;
              let v517 = v516 * 4u;
              let v518 = v517 >> 2u;
              if p10 {
                p42 = bitcast<f32>(const_bits_7fc00000);
              } else {
                let v519 = (p9 == 0.0f);
                if v519 {
                  if v144 {
                    p40 = 0.0f;
                  } else {
                    p40 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p41 = p40;
                } else {
                  let v520 = l1_acc[p12];
                  let v521 = v520 / p9;
                  p41 = v521;
                }
                p42 = p41;
              }
              loop {
                v522 = (v136 == 1u);
                if v522 {
                  loop {
                    let v523 = bitcast<u32>(p42);
                    let v524 = v523 >> 16u;
                    let v525 = v524 & 32768u;
                    let v526 = v523 & 2147483647u;
                    let v527 = (v526 > 2139095040u);
                    if v527 {
                      let v528 = v525 | 32256u;
                      p51 = v528;
                      break;
                    }
                    let v529 = (v526 >= 1199566848u);
                    if v529 {
                      let v530 = v525 | 31744u;
                      p51 = v530;
                      break;
                    }
                    let v531 = (v526 < 855638017u);
                    if v531 {
                      p51 = v525;
                      break;
                    }
                    let v532 = v526 >> 23u;
                    let v533 = (v532 < 113u);
                    if v533 {
                      let v534 = v526 & 8388607u;
                      let v535 = v534 | 8388608u;
                      let v536 = 126u - v532;
                      let v537 = v536 & 31u;
                      let v538 = v535 >> v537;
                      let v539 = 1u << v537;
                      let v540 = v539 - 1u;
                      let v541 = v535 & v540;
                      let v542 = v536 - 1u;
                      let v543 = v542 & 31u;
                      let v544 = 1u << v543;
                      let v545 = (v541 > v544);
                      if v545 {
                        p49 = v545;
                      } else {
                        let v546 = (v541 == v544);
                        if v546 {
                          let v547 = v538 & 1u;
                          let v548 = (v547 != 0u);
                          p48 = v548;
                        } else {
                          p48 = v546;
                        }
                        p49 = p48;
                      }
                      if p49 {
                        let v549 = v538 + 1u;
                        p50 = v549;
                      } else {
                        p50 = v538;
                      }
                      let v550 = v525 | p50;
                      p51 = v550;
                      break;
                    }
                    let v551 = v526 & 8388607u;
                    let v552 = v532 - 112u;
                    let v553 = v552 << 10u;
                    let v554 = v551 >> 13u;
                    let v555 = v553 | v554;
                    let v556 = v551 & 8191u;
                    let v557 = (v556 > 4096u);
                    if v557 {
                      p46 = v557;
                    } else {
                      let v558 = (v556 == 4096u);
                      if v558 {
                        let v559 = v555 & 1u;
                        let v560 = (v559 != 0u);
                        p45 = v560;
                      } else {
                        p45 = v558;
                      }
                      p46 = p45;
                    }
                    if p46 {
                      let v561 = v555 + 1u;
                      p47 = v561;
                    } else {
                      p47 = v555;
                    }
                    let v562 = v525 | p47;
                    p51 = v562;
                    break;
                  }
                  p52 = p51;
                  break;
                }
                let v563 = (v136 == 2u);
                if v563 {
                  loop {
                    let v564 = bitcast<u32>(p42);
                    let v565 = v564 & 2139095040u;
                    let v566 = (v565 == 2139095040u);
                    if v566 {
                      let v567 = v564 & 8388607u;
                      let v568 = (v567 != 0u);
                      p43 = v568;
                    } else {
                      p43 = v566;
                    }
                    if p43 {
                      let v569 = v564 >> 16u;
                      let v570 = v569 | 64u;
                      let v571 = v570 & 65535u;
                      p44 = v571;
                      break;
                    }
                    let v572 = v564 + 32767u;
                    let v573 = v564 >> 16u;
                    let v574 = v573 & 1u;
                    let v575 = v572 + v574;
                    let v576 = v575 >> 16u;
                    p44 = v576;
                    break;
                  }
                  p52 = p44;
                  break;
                }
                let v577 = bitcast<u32>(p42);
                p52 = v577;
                break;
              }
              if p10 {
                p55 = bitcast<f32>(const_bits_7fc00000);
              } else {
                let v578 = (p9 == 0.0f);
                if v578 {
                  if v144 {
                    p53 = 0.0f;
                  } else {
                    p53 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p54 = p53;
                } else {
                  let v579 = p12 + 1u;
                  let v580 = l1_acc[v579];
                  let v581 = v580 / p9;
                  p54 = v581;
                }
                p55 = p54;
              }
              loop {
                if v522 {
                  loop {
                    let v582 = bitcast<u32>(p55);
                    let v583 = v582 >> 16u;
                    let v584 = v583 & 32768u;
                    let v585 = v582 & 2147483647u;
                    let v586 = (v585 > 2139095040u);
                    if v586 {
                      let v587 = v584 | 32256u;
                      p64 = v587;
                      break;
                    }
                    let v588 = (v585 >= 1199566848u);
                    if v588 {
                      let v589 = v584 | 31744u;
                      p64 = v589;
                      break;
                    }
                    let v590 = (v585 < 855638017u);
                    if v590 {
                      p64 = v584;
                      break;
                    }
                    let v591 = v585 >> 23u;
                    let v592 = (v591 < 113u);
                    if v592 {
                      let v593 = v585 & 8388607u;
                      let v594 = v593 | 8388608u;
                      let v595 = 126u - v591;
                      let v596 = v595 & 31u;
                      let v597 = v594 >> v596;
                      let v598 = 1u << v596;
                      let v599 = v598 - 1u;
                      let v600 = v594 & v599;
                      let v601 = v595 - 1u;
                      let v602 = v601 & 31u;
                      let v603 = 1u << v602;
                      let v604 = (v600 > v603);
                      if v604 {
                        p62 = v604;
                      } else {
                        let v605 = (v600 == v603);
                        if v605 {
                          let v606 = v597 & 1u;
                          let v607 = (v606 != 0u);
                          p61 = v607;
                        } else {
                          p61 = v605;
                        }
                        p62 = p61;
                      }
                      if p62 {
                        let v608 = v597 + 1u;
                        p63 = v608;
                      } else {
                        p63 = v597;
                      }
                      let v609 = v584 | p63;
                      p64 = v609;
                      break;
                    }
                    let v610 = v585 & 8388607u;
                    let v611 = v591 - 112u;
                    let v612 = v611 << 10u;
                    let v613 = v610 >> 13u;
                    let v614 = v612 | v613;
                    let v615 = v610 & 8191u;
                    let v616 = (v615 > 4096u);
                    if v616 {
                      p59 = v616;
                    } else {
                      let v617 = (v615 == 4096u);
                      if v617 {
                        let v618 = v614 & 1u;
                        let v619 = (v618 != 0u);
                        p58 = v619;
                      } else {
                        p58 = v617;
                      }
                      p59 = p58;
                    }
                    if p59 {
                      let v620 = v614 + 1u;
                      p60 = v620;
                    } else {
                      p60 = v614;
                    }
                    let v621 = v584 | p60;
                    p64 = v621;
                    break;
                  }
                  p65 = p64;
                  break;
                }
                let v622 = (v136 == 2u);
                if v622 {
                  loop {
                    let v623 = bitcast<u32>(p55);
                    let v624 = v623 & 2139095040u;
                    let v625 = (v624 == 2139095040u);
                    if v625 {
                      let v626 = v623 & 8388607u;
                      let v627 = (v626 != 0u);
                      p56 = v627;
                    } else {
                      p56 = v625;
                    }
                    if p56 {
                      let v628 = v623 >> 16u;
                      let v629 = v628 | 64u;
                      let v630 = v629 & 65535u;
                      p57 = v630;
                      break;
                    }
                    let v631 = v623 + 32767u;
                    let v632 = v623 >> 16u;
                    let v633 = v632 & 1u;
                    let v634 = v631 + v633;
                    let v635 = v634 >> 16u;
                    p57 = v635;
                    break;
                  }
                  p65 = p57;
                  break;
                }
                let v636 = bitcast<u32>(p55);
                p65 = v636;
                break;
              }
              let v637 = p65 << 16u;
              let v638 = p52 | v637;
              atomicStore(&AO[(v518 * 4u) >> 2u], v638);
            } else {
              if p10 {
                p29 = bitcast<f32>(const_bits_7fc00000);
              } else {
                let v639 = (p9 == 0.0f);
                if v639 {
                  if v144 {
                    p27 = 0.0f;
                  } else {
                    p27 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p28 = p27;
                } else {
                  let v640 = l1_acc[p12];
                  let v641 = v640 / p9;
                  p28 = v641;
                }
                p29 = p28;
              }
              loop {
                let v642 = (v136 == 1u);
                if v642 {
                  loop {
                    let v643 = bitcast<u32>(p29);
                    let v644 = v643 >> 16u;
                    let v645 = v644 & 32768u;
                    let v646 = v643 & 2147483647u;
                    let v647 = (v646 > 2139095040u);
                    if v647 {
                      let v648 = v645 | 32256u;
                      p38 = v648;
                      break;
                    }
                    let v649 = (v646 >= 1199566848u);
                    if v649 {
                      let v650 = v645 | 31744u;
                      p38 = v650;
                      break;
                    }
                    let v651 = (v646 < 855638017u);
                    if v651 {
                      p38 = v645;
                      break;
                    }
                    let v652 = v646 >> 23u;
                    let v653 = (v652 < 113u);
                    if v653 {
                      let v654 = v646 & 8388607u;
                      let v655 = v654 | 8388608u;
                      let v656 = 126u - v652;
                      let v657 = v656 & 31u;
                      let v658 = v655 >> v657;
                      let v659 = 1u << v657;
                      let v660 = v659 - 1u;
                      let v661 = v655 & v660;
                      let v662 = v656 - 1u;
                      let v663 = v662 & 31u;
                      let v664 = 1u << v663;
                      let v665 = (v661 > v664);
                      if v665 {
                        p36 = v665;
                      } else {
                        let v666 = (v661 == v664);
                        if v666 {
                          let v667 = v658 & 1u;
                          let v668 = (v667 != 0u);
                          p35 = v668;
                        } else {
                          p35 = v666;
                        }
                        p36 = p35;
                      }
                      if p36 {
                        let v669 = v658 + 1u;
                        p37 = v669;
                      } else {
                        p37 = v658;
                      }
                      let v670 = v645 | p37;
                      p38 = v670;
                      break;
                    }
                    let v671 = v646 & 8388607u;
                    let v672 = v652 - 112u;
                    let v673 = v672 << 10u;
                    let v674 = v671 >> 13u;
                    let v675 = v673 | v674;
                    let v676 = v671 & 8191u;
                    let v677 = (v676 > 4096u);
                    if v677 {
                      p33 = v677;
                    } else {
                      let v678 = (v676 == 4096u);
                      if v678 {
                        let v679 = v675 & 1u;
                        let v680 = (v679 != 0u);
                        p32 = v680;
                      } else {
                        p32 = v678;
                      }
                      p33 = p32;
                    }
                    if p33 {
                      let v681 = v675 + 1u;
                      p34 = v681;
                    } else {
                      p34 = v675;
                    }
                    let v682 = v645 | p34;
                    p38 = v682;
                    break;
                  }
                  p39 = p38;
                  break;
                }
                let v683 = (v136 == 2u);
                if v683 {
                  loop {
                    let v684 = bitcast<u32>(p29);
                    let v685 = v684 & 2139095040u;
                    let v686 = (v685 == 2139095040u);
                    if v686 {
                      let v687 = v684 & 8388607u;
                      let v688 = (v687 != 0u);
                      p30 = v688;
                    } else {
                      p30 = v686;
                    }
                    if p30 {
                      let v689 = v684 >> 16u;
                      let v690 = v689 | 64u;
                      let v691 = v690 & 65535u;
                      p31 = v691;
                      break;
                    }
                    let v692 = v684 + 32767u;
                    let v693 = v684 >> 16u;
                    let v694 = v693 & 1u;
                    let v695 = v692 + v694;
                    let v696 = v695 >> 16u;
                    p31 = v696;
                    break;
                  }
                  p39 = p31;
                  break;
                }
                let v697 = bitcast<u32>(p29);
                p39 = v697;
                break;
              }
              let v698 = v510 * 16u;
              let v699 = v502 >> 1u;
              let v700 = v699 * 4u;
              let v701 = v700 >> 2u;
              let v702 = v698 & 31u;
              let v703 = 65535u << v702;
              let v704 = ~v703;
              let v705 = atomicAnd(&AO[(v701 * 4u) >> 2u], v704);
              let v706 = p39 & 65535u;
              let v707 = v706 << v702;
              let v708 = atomicOr(&AO[(v701 * 4u) >> 2u], v707);
            }
          } else {
            let v709 = (p12 == 0u);
            if v709 {
              if p10 {
                p15 = bitcast<f32>(const_bits_7fc00000);
              } else {
                let v710 = (p9 == 0.0f);
                if v710 {
                  if v144 {
                    p13 = 0.0f;
                  } else {
                    p13 = bitcast<f32>(const_bits_7fc00000);
                  }
                  p14 = p13;
                } else {
                  let v711 = l1_acc[p12];
                  let v712 = v711 / p9;
                  p14 = v712;
                }
                p15 = p14;
              }
              loop {
                let v713 = (v136 == 1u);
                if v713 {
                  loop {
                    let v714 = bitcast<u32>(p15);
                    let v715 = v714 >> 16u;
                    let v716 = v715 & 32768u;
                    let v717 = v714 & 2147483647u;
                    let v718 = (v717 > 2139095040u);
                    if v718 {
                      let v719 = v716 | 32256u;
                      p24 = v719;
                      break;
                    }
                    let v720 = (v717 >= 1199566848u);
                    if v720 {
                      let v721 = v716 | 31744u;
                      p24 = v721;
                      break;
                    }
                    let v722 = (v717 < 855638017u);
                    if v722 {
                      p24 = v716;
                      break;
                    }
                    let v723 = v717 >> 23u;
                    let v724 = (v723 < 113u);
                    if v724 {
                      let v725 = v717 & 8388607u;
                      let v726 = v725 | 8388608u;
                      let v727 = 126u - v723;
                      let v728 = v727 & 31u;
                      let v729 = v726 >> v728;
                      let v730 = 1u << v728;
                      let v731 = v730 - 1u;
                      let v732 = v726 & v731;
                      let v733 = v727 - 1u;
                      let v734 = v733 & 31u;
                      let v735 = 1u << v734;
                      let v736 = (v732 > v735);
                      if v736 {
                        p22 = v736;
                      } else {
                        let v737 = (v732 == v735);
                        if v737 {
                          let v738 = v729 & 1u;
                          let v739 = (v738 != 0u);
                          p21 = v739;
                        } else {
                          p21 = v737;
                        }
                        p22 = p21;
                      }
                      if p22 {
                        let v740 = v729 + 1u;
                        p23 = v740;
                      } else {
                        p23 = v729;
                      }
                      let v741 = v716 | p23;
                      p24 = v741;
                      break;
                    }
                    let v742 = v717 & 8388607u;
                    let v743 = v723 - 112u;
                    let v744 = v743 << 10u;
                    let v745 = v742 >> 13u;
                    let v746 = v744 | v745;
                    let v747 = v742 & 8191u;
                    let v748 = (v747 > 4096u);
                    if v748 {
                      p19 = v748;
                    } else {
                      let v749 = (v747 == 4096u);
                      if v749 {
                        let v750 = v746 & 1u;
                        let v751 = (v750 != 0u);
                        p18 = v751;
                      } else {
                        p18 = v749;
                      }
                      p19 = p18;
                    }
                    if p19 {
                      let v752 = v746 + 1u;
                      p20 = v752;
                    } else {
                      p20 = v746;
                    }
                    let v753 = v716 | p20;
                    p24 = v753;
                    break;
                  }
                  p25 = p24;
                  break;
                }
                let v754 = (v136 == 2u);
                if v754 {
                  loop {
                    let v755 = bitcast<u32>(p15);
                    let v756 = v755 & 2139095040u;
                    let v757 = (v756 == 2139095040u);
                    if v757 {
                      let v758 = v755 & 8388607u;
                      let v759 = (v758 != 0u);
                      p16 = v759;
                    } else {
                      p16 = v757;
                    }
                    if p16 {
                      let v760 = v755 >> 16u;
                      let v761 = v760 | 64u;
                      let v762 = v761 & 65535u;
                      p17 = v762;
                      break;
                    }
                    let v763 = v755 + 32767u;
                    let v764 = v755 >> 16u;
                    let v765 = v764 & 1u;
                    let v766 = v763 + v765;
                    let v767 = v766 >> 16u;
                    p17 = v767;
                    break;
                  }
                  p25 = p17;
                  break;
                }
                let v768 = bitcast<u32>(p15);
                p25 = v768;
                break;
              }
              let v769 = v510 * 16u;
              let v770 = v502 >> 1u;
              let v771 = v770 * 4u;
              let v772 = v771 >> 2u;
              let v773 = v769 & 31u;
              let v774 = 65535u << v773;
              let v775 = ~v774;
              let v776 = atomicAnd(&AO[(v772 * 4u) >> 2u], v775);
              let v777 = p25 & 65535u;
              let v778 = v777 << v773;
              let v779 = atomicOr(&AO[(v772 * 4u) >> 2u], v778);
            }
          }
        }
      }
      continuing {
        let v780 = p12 + 1u;
        p12 = v780;
      }
    }
    break;
  }
  return;
}
