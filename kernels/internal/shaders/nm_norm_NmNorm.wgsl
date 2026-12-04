var<private> kErfInv: array<f32, 80>;
@group(0) @binding(4) var<uniform> np: array<vec4<u32>, 3>;
@group(0) @binding(0) var<storage, read_write> NX: array<u32>;
@group(0) @binding(1) var<storage, read_write> NS: array<u32>;
@group(0) @binding(2) var<storage, read_write> NO: array<u32>;
@group(0) @binding(3) var<storage, read_write> NB: array<u32>;
var<workgroup> nsh: array<f32, 256>;

@compute @workgroup_size(256, 1, 1)
fn NmNorm(@builtin(workgroup_id) a_NmNorm_gid: vec3<u32>, @builtin(local_invocation_id) a_NmNorm_tid: vec3<u32>) {
  var p1: f32;
  var p2: u32;
  var p3: u32;
  var p4: f32;
  var p5: f32;
  var p6: u32;
  var p7: u32;
  var p8: bool;
  var p9: bool;
  var p10: u32;
  var p11: u32;
  var p12: bool;
  var p13: bool;
  var p14: u32;
  var p15: u32;
  var p16: f32;
  var p17: f32;
  var p18: f32;
  var p19: bool;
  var p20: bool;
  var p21: u32;
  var p22: u32;
  var p23: f32;
  var p24: f32;
  var p25: f32;
  var p26: bool;
  var p27: bool;
  var p28: bool;
  var p29: u32;
  var p30: u32;
  var p31: f32;
  var p32: f32;
  var p33: f32;
  var p34: u32;
  var p35: bool;
  var p36: bool;
  var p37: u32;
  var p38: u32;
  var p39: f32;
  var p40: f32;
  var p41: f32;
  var p42: bool;
  var p43: bool;
  var p44: u32;
  var p45: u32;
  var p46: f32;
  var p47: f32;
  var p48: f32;
  var p49: bool;
  var p50: bool;
  var p51: bool;
  var p52: u32;
  var p53: u32;
  var p54: f32;
  var p55: f32;
  var p56: f32;
  var p57: bool;
  var p58: u32;
  var p59: bool;
  var p60: bool;
  var p61: u32;
  var p62: bool;
  var p63: bool;
  var p64: u32;
  var p65: u32;
  var p66: u32;
  var p67: bool;
  var p68: bool;
  var p69: u32;
  var p70: u32;
  var p71: f32;
  var p72: f32;
  var p73: f32;
  var p74: bool;
  var p75: bool;
  var p76: u32;
  var p77: u32;
  var p78: f32;
  var p79: f32;
  var p80: f32;
  var p81: bool;
  var p82: bool;
  var p83: bool;
  var p84: u32;
  var p85: u32;
  var p86: f32;
  var p87: f32;
  var p88: f32;
  var p89: bool;
  var p90: u32;
  var p91: bool;
  var p92: bool;
  var p93: u32;
  var p94: bool;
  var p95: bool;
  var p96: u32;
  var p97: u32;
  var p98: u32;
  var p99: bool;
  var p100: bool;
  var p101: u32;
  var p102: u32;
  var p103: f32;
  var p104: f32;
  var p105: f32;
  var p106: bool;
  var p107: bool;
  var p108: u32;
  var p109: u32;
  var p110: f32;
  var p111: f32;
  var v132: bool;
  var v205: bool;
  var v283: bool;
  let v111 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v111;
  let v112 = a_NmNorm_gid;
  let v113 = a_NmNorm_tid;
  loop {
    let v114 = v112[1];
    let v115 = np[2][3];
    let v116 = v114 * v115;
    let v117 = v112[0];
    let v118 = v116 + v117;
    let v119 = v113[0];
    let v120 = np[0][3];
    let v121 = (v118 >= v120);
    if v121 {
      break;
    }
    let v122 = np[1][0];
    let v123 = f32(v122);
    let v124 = np[1][1];
    let v125 = (v124 == 0u);
    if v125 {
      p1 = 0.0f;
      p2 = v119;
      loop {
        let v126 = (p2 < v122);
        if !(v126) {
          break;
        }
        let v127 = np[0][0];
        let v128 = np[0][1];
        let v129 = v118 * v122;
        let v130 = v128 + v129;
        let v131 = v130 + p2;
        loop {
          v132 = (v127 == 1u);
          if v132 {
            p106 = v132;
          } else {
            let v133 = (v127 == 2u);
            p106 = v133;
          }
          if p106 {
            p108 = 2u;
            break;
          }
          let v134 = (v127 == 6u);
          if v134 {
            p107 = v134;
          } else {
            let v135 = (v127 == 7u);
            p107 = v135;
          }
          if p107 {
            p108 = 1u;
            break;
          }
          let v136 = (v127 == 5u);
          if v136 {
            p108 = 8u;
            break;
          }
          p108 = 4u;
          break;
        }
        loop {
          let v137 = (p108 == 4u);
          if v137 {
            let v138 = v131 * 4u;
            let v139 = v138 >> 2u;
            let v140 = NX[(v139 * 4u) >> 2u];
            p109 = v140;
            break;
          }
          let v141 = (p108 == 2u);
          if v141 {
            let v142 = v131 >> 1u;
            let v143 = v142 * 4u;
            let v144 = v143 >> 2u;
            let v145 = NX[(v144 * 4u) >> 2u];
            let v146 = v131 & 1u;
            let v147 = v146 * 16u;
            let v148 = v147 & 31u;
            let v149 = v145 >> v148;
            let v150 = v149 & 65535u;
            p109 = v150;
            break;
          }
          let v151 = v131 >> 2u;
          let v152 = v151 * 4u;
          let v153 = v152 >> 2u;
          let v154 = NX[(v153 * 4u) >> 2u];
          let v155 = v131 & 3u;
          let v156 = v155 * 8u;
          let v157 = v156 & 31u;
          let v158 = v154 >> v157;
          let v159 = v158 & 255u;
          p109 = v159;
          break;
        }
        loop {
          if v132 {
            loop {
              let v160 = p109 & 32768u;
              let v161 = v160 << 16u;
              let v162 = p109 >> 10u;
              let v163 = v162 & 31u;
              let v164 = p109 & 1023u;
              let v165 = (v163 == 31u);
              if v165 {
                let v166 = v161 | 2139095040u;
                let v167 = v164 << 13u;
                let v168 = v166 | v167;
                let v169 = bitcast<f32>(v168);
                p110 = v169;
                break;
              }
              let v170 = (v163 == 0u);
              if v170 {
                let v171 = (v164 == 0u);
                if v171 {
                  let v172 = bitcast<f32>(v161);
                  p110 = v172;
                  break;
                }
                let v173 = f32(v164);
                let v174 = v173 * 5.9604645E-8f;
                let v175 = bitcast<u32>(v174);
                let v176 = v175 | v161;
                let v177 = bitcast<f32>(v176);
                p110 = v177;
                break;
              }
              let v178 = v163 + 112u;
              let v179 = v178 << 23u;
              let v180 = v161 | v179;
              let v181 = v164 << 13u;
              let v182 = v180 | v181;
              let v183 = bitcast<f32>(v182);
              p110 = v183;
              break;
            }
            p111 = p110;
            break;
          }
          let v184 = (v127 == 2u);
          if v184 {
            let v185 = p109 << 16u;
            let v186 = bitcast<f32>(v185);
            p111 = v186;
            break;
          }
          let v187 = bitcast<f32>(p109);
          p111 = v187;
          break;
        }
        let v188 = p1 + p111;
        continuing {
          let v189 = p2 + 256u;
          p1 = v188;
          p2 = v189;
        }
      }
      nsh[v119] = p1;
      workgroupBarrier();
      p3 = 128u;
      loop {
        let v190 = (p3 > 0u);
        if !(v190) {
          break;
        }
        let v191 = (v119 < p3);
        if v191 {
          let v192 = nsh[v119];
          let v193 = v119 + p3;
          let v194 = nsh[v193];
          let v195 = v192 + v194;
          nsh[v119] = v195;
        }
        workgroupBarrier();
        continuing {
          let v196 = p3 >> 1u;
          p3 = v196;
        }
      }
      let v197 = nsh[0];
      workgroupBarrier();
      let v198 = v197 / v123;
      p4 = v198;
    } else {
      p4 = 0.0f;
    }
    p5 = 0.0f;
    p6 = v119;
    loop {
      let v199 = (p6 < v122);
      if !(v199) {
        break;
      }
      let v200 = np[0][0];
      let v201 = np[0][1];
      let v202 = v118 * v122;
      let v203 = v201 + v202;
      let v204 = v203 + p6;
      loop {
        v205 = (v200 == 1u);
        if v205 {
          p99 = v205;
        } else {
          let v206 = (v200 == 2u);
          p99 = v206;
        }
        if p99 {
          p101 = 2u;
          break;
        }
        let v207 = (v200 == 6u);
        if v207 {
          p100 = v207;
        } else {
          let v208 = (v200 == 7u);
          p100 = v208;
        }
        if p100 {
          p101 = 1u;
          break;
        }
        let v209 = (v200 == 5u);
        if v209 {
          p101 = 8u;
          break;
        }
        p101 = 4u;
        break;
      }
      loop {
        let v210 = (p101 == 4u);
        if v210 {
          let v211 = v204 * 4u;
          let v212 = v211 >> 2u;
          let v213 = NX[(v212 * 4u) >> 2u];
          p102 = v213;
          break;
        }
        let v214 = (p101 == 2u);
        if v214 {
          let v215 = v204 >> 1u;
          let v216 = v215 * 4u;
          let v217 = v216 >> 2u;
          let v218 = NX[(v217 * 4u) >> 2u];
          let v219 = v204 & 1u;
          let v220 = v219 * 16u;
          let v221 = v220 & 31u;
          let v222 = v218 >> v221;
          let v223 = v222 & 65535u;
          p102 = v223;
          break;
        }
        let v224 = v204 >> 2u;
        let v225 = v224 * 4u;
        let v226 = v225 >> 2u;
        let v227 = NX[(v226 * 4u) >> 2u];
        let v228 = v204 & 3u;
        let v229 = v228 * 8u;
        let v230 = v229 & 31u;
        let v231 = v227 >> v230;
        let v232 = v231 & 255u;
        p102 = v232;
        break;
      }
      loop {
        if v205 {
          loop {
            let v233 = p102 & 32768u;
            let v234 = v233 << 16u;
            let v235 = p102 >> 10u;
            let v236 = v235 & 31u;
            let v237 = p102 & 1023u;
            let v238 = (v236 == 31u);
            if v238 {
              let v239 = v234 | 2139095040u;
              let v240 = v237 << 13u;
              let v241 = v239 | v240;
              let v242 = bitcast<f32>(v241);
              p103 = v242;
              break;
            }
            let v243 = (v236 == 0u);
            if v243 {
              let v244 = (v237 == 0u);
              if v244 {
                let v245 = bitcast<f32>(v234);
                p103 = v245;
                break;
              }
              let v246 = f32(v237);
              let v247 = v246 * 5.9604645E-8f;
              let v248 = bitcast<u32>(v247);
              let v249 = v248 | v234;
              let v250 = bitcast<f32>(v249);
              p103 = v250;
              break;
            }
            let v251 = v236 + 112u;
            let v252 = v251 << 23u;
            let v253 = v234 | v252;
            let v254 = v237 << 13u;
            let v255 = v253 | v254;
            let v256 = bitcast<f32>(v255);
            p103 = v256;
            break;
          }
          p104 = p103;
          break;
        }
        let v257 = (v200 == 2u);
        if v257 {
          let v258 = p102 << 16u;
          let v259 = bitcast<f32>(v258);
          p104 = v259;
          break;
        }
        let v260 = bitcast<f32>(p102);
        p104 = v260;
        break;
      }
      let v261 = (v124 != 0u);
      if v261 {
        p105 = p104;
      } else {
        let v262 = p104 - p4;
        p105 = v262;
      }
      let v263 = p105 * p105;
      let v264 = p5 + v263;
      continuing {
        let v265 = p6 + 256u;
        p5 = v264;
        p6 = v265;
      }
    }
    nsh[v119] = p5;
    workgroupBarrier();
    p7 = 128u;
    loop {
      let v266 = (p7 > 0u);
      if !(v266) {
        break;
      }
      let v267 = (v119 < p7);
      if v267 {
        let v268 = nsh[v119];
        let v269 = v119 + p7;
        let v270 = nsh[v269];
        let v271 = v268 + v270;
        nsh[v119] = v271;
      }
      workgroupBarrier();
      continuing {
        let v272 = p7 >> 1u;
        p7 = v272;
      }
    }
    let v273 = nsh[0];
    workgroupBarrier();
    let v274 = v273 / v123;
    let v275 = bitcast<f32>(np[2][2]);
    let v276 = v274 + v275;
    let v277 = sqrt(v276);
    let v278 = 1.0f / v277;
    let v279 = np[0][2];
    let v280 = v118 * v122;
    let v281 = v279 + v280;
    let v282 = np[0][0];
    loop {
      v283 = (v282 == 1u);
      if v283 {
        p8 = v283;
      } else {
        let v284 = (v282 == 2u);
        p8 = v284;
      }
      if p8 {
        p10 = 2u;
        break;
      }
      let v285 = (v282 == 6u);
      if v285 {
        p9 = v285;
      } else {
        let v286 = (v282 == 7u);
        p9 = v286;
      }
      if p9 {
        p10 = 1u;
        break;
      }
      let v287 = (v282 == 5u);
      if v287 {
        p10 = 8u;
        break;
      }
      p10 = 4u;
      break;
    }
    let v288 = (p10 == 2u);
    if v288 {
      let v289 = 2u * v119;
      p34 = v289;
      loop {
        let v290 = (p34 < v122);
        if !(v290) {
          break;
        }
        let v291 = np[0][1];
        let v292 = v291 + v280;
        let v293 = v292 + p34;
        loop {
          if v283 {
            p35 = v283;
          } else {
            let v294 = (v282 == 2u);
            p35 = v294;
          }
          if p35 {
            p37 = 2u;
            break;
          }
          let v295 = (v282 == 6u);
          if v295 {
            p36 = v295;
          } else {
            let v296 = (v282 == 7u);
            p36 = v296;
          }
          if p36 {
            p37 = 1u;
            break;
          }
          let v297 = (v282 == 5u);
          if v297 {
            p37 = 8u;
            break;
          }
          p37 = 4u;
          break;
        }
        loop {
          let v298 = (p37 == 4u);
          if v298 {
            let v299 = v293 * 4u;
            let v300 = v299 >> 2u;
            let v301 = NX[(v300 * 4u) >> 2u];
            p38 = v301;
            break;
          }
          let v302 = (p37 == 2u);
          if v302 {
            let v303 = v293 >> 1u;
            let v304 = v303 * 4u;
            let v305 = v304 >> 2u;
            let v306 = NX[(v305 * 4u) >> 2u];
            let v307 = v293 & 1u;
            let v308 = v307 * 16u;
            let v309 = v308 & 31u;
            let v310 = v306 >> v309;
            let v311 = v310 & 65535u;
            p38 = v311;
            break;
          }
          let v312 = v293 >> 2u;
          let v313 = v312 * 4u;
          let v314 = v313 >> 2u;
          let v315 = NX[(v314 * 4u) >> 2u];
          let v316 = v293 & 3u;
          let v317 = v316 * 8u;
          let v318 = v317 & 31u;
          let v319 = v315 >> v318;
          let v320 = v319 & 255u;
          p38 = v320;
          break;
        }
        loop {
          if v283 {
            loop {
              let v321 = p38 & 32768u;
              let v322 = v321 << 16u;
              let v323 = p38 >> 10u;
              let v324 = v323 & 31u;
              let v325 = p38 & 1023u;
              let v326 = (v324 == 31u);
              if v326 {
                let v327 = v322 | 2139095040u;
                let v328 = v325 << 13u;
                let v329 = v327 | v328;
                let v330 = bitcast<f32>(v329);
                p39 = v330;
                break;
              }
              let v331 = (v324 == 0u);
              if v331 {
                let v332 = (v325 == 0u);
                if v332 {
                  let v333 = bitcast<f32>(v322);
                  p39 = v333;
                  break;
                }
                let v334 = f32(v325);
                let v335 = v334 * 5.9604645E-8f;
                let v336 = bitcast<u32>(v335);
                let v337 = v336 | v322;
                let v338 = bitcast<f32>(v337);
                p39 = v338;
                break;
              }
              let v339 = v324 + 112u;
              let v340 = v339 << 23u;
              let v341 = v322 | v340;
              let v342 = v325 << 13u;
              let v343 = v341 | v342;
              let v344 = bitcast<f32>(v343);
              p39 = v344;
              break;
            }
            p40 = p39;
            break;
          }
          let v345 = (v282 == 2u);
          if v345 {
            let v346 = p38 << 16u;
            let v347 = bitcast<f32>(v346);
            p40 = v347;
            break;
          }
          let v348 = bitcast<f32>(p38);
          p40 = v348;
          break;
        }
        let v349 = (v124 != 0u);
        if v349 {
          p41 = p40;
        } else {
          let v350 = p40 - p4;
          p41 = v350;
        }
        let v351 = p41 * v278;
        let v352 = np[1][2];
        let v353 = (v352 != 0u);
        if v353 {
          let v354 = np[2][0];
          let v355 = v354 + p34;
          loop {
            if v283 {
              p42 = v283;
            } else {
              let v356 = (v282 == 2u);
              p42 = v356;
            }
            if p42 {
              p44 = 2u;
              break;
            }
            let v357 = (v282 == 6u);
            if v357 {
              p43 = v357;
            } else {
              let v358 = (v282 == 7u);
              p43 = v358;
            }
            if p43 {
              p44 = 1u;
              break;
            }
            let v359 = (v282 == 5u);
            if v359 {
              p44 = 8u;
              break;
            }
            p44 = 4u;
            break;
          }
          loop {
            let v360 = (p44 == 4u);
            if v360 {
              let v361 = v355 * 4u;
              let v362 = v361 >> 2u;
              let v363 = NS[(v362 * 4u) >> 2u];
              p45 = v363;
              break;
            }
            let v364 = (p44 == 2u);
            if v364 {
              let v365 = v355 >> 1u;
              let v366 = v365 * 4u;
              let v367 = v366 >> 2u;
              let v368 = NS[(v367 * 4u) >> 2u];
              let v369 = v355 & 1u;
              let v370 = v369 * 16u;
              let v371 = v370 & 31u;
              let v372 = v368 >> v371;
              let v373 = v372 & 65535u;
              p45 = v373;
              break;
            }
            let v374 = v355 >> 2u;
            let v375 = v374 * 4u;
            let v376 = v375 >> 2u;
            let v377 = NS[(v376 * 4u) >> 2u];
            let v378 = v355 & 3u;
            let v379 = v378 * 8u;
            let v380 = v379 & 31u;
            let v381 = v377 >> v380;
            let v382 = v381 & 255u;
            p45 = v382;
            break;
          }
          loop {
            if v283 {
              loop {
                let v383 = p45 & 32768u;
                let v384 = v383 << 16u;
                let v385 = p45 >> 10u;
                let v386 = v385 & 31u;
                let v387 = p45 & 1023u;
                let v388 = (v386 == 31u);
                if v388 {
                  let v389 = v384 | 2139095040u;
                  let v390 = v387 << 13u;
                  let v391 = v389 | v390;
                  let v392 = bitcast<f32>(v391);
                  p46 = v392;
                  break;
                }
                let v393 = (v386 == 0u);
                if v393 {
                  let v394 = (v387 == 0u);
                  if v394 {
                    let v395 = bitcast<f32>(v384);
                    p46 = v395;
                    break;
                  }
                  let v396 = f32(v387);
                  let v397 = v396 * 5.9604645E-8f;
                  let v398 = bitcast<u32>(v397);
                  let v399 = v398 | v384;
                  let v400 = bitcast<f32>(v399);
                  p46 = v400;
                  break;
                }
                let v401 = v386 + 112u;
                let v402 = v401 << 23u;
                let v403 = v384 | v402;
                let v404 = v387 << 13u;
                let v405 = v403 | v404;
                let v406 = bitcast<f32>(v405);
                p46 = v406;
                break;
              }
              p47 = p46;
              break;
            }
            let v407 = (v282 == 2u);
            if v407 {
              let v408 = p45 << 16u;
              let v409 = bitcast<f32>(v408);
              p47 = v409;
              break;
            }
            let v410 = bitcast<f32>(p45);
            p47 = v410;
            break;
          }
          let v411 = v351 * p47;
          p48 = v411;
        } else {
          p48 = v351;
        }
        let v412 = np[1][3];
        let v413 = (v412 != 0u);
        if v413 {
          p49 = v125;
        } else {
          p49 = v413;
        }
        if p49 {
          let v414 = np[2][1];
          let v415 = v414 + p34;
          loop {
            if v283 {
              p50 = v283;
            } else {
              let v416 = (v282 == 2u);
              p50 = v416;
            }
            if p50 {
              p52 = 2u;
              break;
            }
            let v417 = (v282 == 6u);
            if v417 {
              p51 = v417;
            } else {
              let v418 = (v282 == 7u);
              p51 = v418;
            }
            if p51 {
              p52 = 1u;
              break;
            }
            let v419 = (v282 == 5u);
            if v419 {
              p52 = 8u;
              break;
            }
            p52 = 4u;
            break;
          }
          loop {
            let v420 = (p52 == 4u);
            if v420 {
              let v421 = v415 * 4u;
              let v422 = v421 >> 2u;
              let v423 = NB[(v422 * 4u) >> 2u];
              p53 = v423;
              break;
            }
            let v424 = (p52 == 2u);
            if v424 {
              let v425 = v415 >> 1u;
              let v426 = v425 * 4u;
              let v427 = v426 >> 2u;
              let v428 = NB[(v427 * 4u) >> 2u];
              let v429 = v415 & 1u;
              let v430 = v429 * 16u;
              let v431 = v430 & 31u;
              let v432 = v428 >> v431;
              let v433 = v432 & 65535u;
              p53 = v433;
              break;
            }
            let v434 = v415 >> 2u;
            let v435 = v434 * 4u;
            let v436 = v435 >> 2u;
            let v437 = NB[(v436 * 4u) >> 2u];
            let v438 = v415 & 3u;
            let v439 = v438 * 8u;
            let v440 = v439 & 31u;
            let v441 = v437 >> v440;
            let v442 = v441 & 255u;
            p53 = v442;
            break;
          }
          loop {
            if v283 {
              loop {
                let v443 = p53 & 32768u;
                let v444 = v443 << 16u;
                let v445 = p53 >> 10u;
                let v446 = v445 & 31u;
                let v447 = p53 & 1023u;
                let v448 = (v446 == 31u);
                if v448 {
                  let v449 = v444 | 2139095040u;
                  let v450 = v447 << 13u;
                  let v451 = v449 | v450;
                  let v452 = bitcast<f32>(v451);
                  p54 = v452;
                  break;
                }
                let v453 = (v446 == 0u);
                if v453 {
                  let v454 = (v447 == 0u);
                  if v454 {
                    let v455 = bitcast<f32>(v444);
                    p54 = v455;
                    break;
                  }
                  let v456 = f32(v447);
                  let v457 = v456 * 5.9604645E-8f;
                  let v458 = bitcast<u32>(v457);
                  let v459 = v458 | v444;
                  let v460 = bitcast<f32>(v459);
                  p54 = v460;
                  break;
                }
                let v461 = v446 + 112u;
                let v462 = v461 << 23u;
                let v463 = v444 | v462;
                let v464 = v447 << 13u;
                let v465 = v463 | v464;
                let v466 = bitcast<f32>(v465);
                p54 = v466;
                break;
              }
              p55 = p54;
              break;
            }
            let v467 = (v282 == 2u);
            if v467 {
              let v468 = p53 << 16u;
              let v469 = bitcast<f32>(v468);
              p55 = v469;
              break;
            }
            let v470 = bitcast<f32>(p53);
            p55 = v470;
            break;
          }
          let v471 = p48 + p55;
          p56 = v471;
        } else {
          p56 = p48;
        }
        loop {
          if v283 {
            loop {
              let v472 = bitcast<u32>(p56);
              let v473 = v472 >> 16u;
              let v474 = v473 & 32768u;
              let v475 = v472 & 2147483647u;
              let v476 = (v475 > 2139095040u);
              if v476 {
                let v477 = v474 | 32256u;
                p65 = v477;
                break;
              }
              let v478 = (v475 >= 1199566848u);
              if v478 {
                let v479 = v474 | 31744u;
                p65 = v479;
                break;
              }
              let v480 = (v475 < 855638017u);
              if v480 {
                p65 = v474;
                break;
              }
              let v481 = v475 >> 23u;
              let v482 = (v481 < 113u);
              if v482 {
                let v483 = v475 & 8388607u;
                let v484 = v483 | 8388608u;
                let v485 = 126u - v481;
                let v486 = v485 & 31u;
                let v487 = v484 >> v486;
                let v488 = 1u << v486;
                let v489 = v488 - 1u;
                let v490 = v484 & v489;
                let v491 = v485 - 1u;
                let v492 = v491 & 31u;
                let v493 = 1u << v492;
                let v494 = (v490 > v493);
                if v494 {
                  p63 = v494;
                } else {
                  let v495 = (v490 == v493);
                  if v495 {
                    let v496 = v487 & 1u;
                    let v497 = (v496 != 0u);
                    p62 = v497;
                  } else {
                    p62 = v495;
                  }
                  p63 = p62;
                }
                if p63 {
                  let v498 = v487 + 1u;
                  p64 = v498;
                } else {
                  p64 = v487;
                }
                let v499 = v474 | p64;
                p65 = v499;
                break;
              }
              let v500 = v475 & 8388607u;
              let v501 = v481 - 112u;
              let v502 = v501 << 10u;
              let v503 = v500 >> 13u;
              let v504 = v502 | v503;
              let v505 = v500 & 8191u;
              let v506 = (v505 > 4096u);
              if v506 {
                p60 = v506;
              } else {
                let v507 = (v505 == 4096u);
                if v507 {
                  let v508 = v504 & 1u;
                  let v509 = (v508 != 0u);
                  p59 = v509;
                } else {
                  p59 = v507;
                }
                p60 = p59;
              }
              if p60 {
                let v510 = v504 + 1u;
                p61 = v510;
              } else {
                p61 = v504;
              }
              let v511 = v474 | p61;
              p65 = v511;
              break;
            }
            p66 = p65;
            break;
          }
          let v512 = (v282 == 2u);
          if v512 {
            loop {
              let v513 = bitcast<u32>(p56);
              let v514 = v513 & 2139095040u;
              let v515 = (v514 == 2139095040u);
              if v515 {
                let v516 = v513 & 8388607u;
                let v517 = (v516 != 0u);
                p57 = v517;
              } else {
                p57 = v515;
              }
              if p57 {
                let v518 = v513 >> 16u;
                let v519 = v518 | 64u;
                let v520 = v519 & 65535u;
                p58 = v520;
                break;
              }
              let v521 = v513 + 32767u;
              let v522 = v513 >> 16u;
              let v523 = v522 & 1u;
              let v524 = v521 + v523;
              let v525 = v524 >> 16u;
              p58 = v525;
              break;
            }
            p66 = p58;
            break;
          }
          let v526 = bitcast<u32>(p56);
          p66 = v526;
          break;
        }
        let v527 = p34 + 1u;
        let v528 = v292 + v527;
        loop {
          if v283 {
            p67 = v283;
          } else {
            let v529 = (v282 == 2u);
            p67 = v529;
          }
          if p67 {
            p69 = 2u;
            break;
          }
          let v530 = (v282 == 6u);
          if v530 {
            p68 = v530;
          } else {
            let v531 = (v282 == 7u);
            p68 = v531;
          }
          if p68 {
            p69 = 1u;
            break;
          }
          let v532 = (v282 == 5u);
          if v532 {
            p69 = 8u;
            break;
          }
          p69 = 4u;
          break;
        }
        loop {
          let v533 = (p69 == 4u);
          if v533 {
            let v534 = v528 * 4u;
            let v535 = v534 >> 2u;
            let v536 = NX[(v535 * 4u) >> 2u];
            p70 = v536;
            break;
          }
          let v537 = (p69 == 2u);
          if v537 {
            let v538 = v528 >> 1u;
            let v539 = v538 * 4u;
            let v540 = v539 >> 2u;
            let v541 = NX[(v540 * 4u) >> 2u];
            let v542 = v528 & 1u;
            let v543 = v542 * 16u;
            let v544 = v543 & 31u;
            let v545 = v541 >> v544;
            let v546 = v545 & 65535u;
            p70 = v546;
            break;
          }
          let v547 = v528 >> 2u;
          let v548 = v547 * 4u;
          let v549 = v548 >> 2u;
          let v550 = NX[(v549 * 4u) >> 2u];
          let v551 = v528 & 3u;
          let v552 = v551 * 8u;
          let v553 = v552 & 31u;
          let v554 = v550 >> v553;
          let v555 = v554 & 255u;
          p70 = v555;
          break;
        }
        loop {
          if v283 {
            loop {
              let v556 = p70 & 32768u;
              let v557 = v556 << 16u;
              let v558 = p70 >> 10u;
              let v559 = v558 & 31u;
              let v560 = p70 & 1023u;
              let v561 = (v559 == 31u);
              if v561 {
                let v562 = v557 | 2139095040u;
                let v563 = v560 << 13u;
                let v564 = v562 | v563;
                let v565 = bitcast<f32>(v564);
                p71 = v565;
                break;
              }
              let v566 = (v559 == 0u);
              if v566 {
                let v567 = (v560 == 0u);
                if v567 {
                  let v568 = bitcast<f32>(v557);
                  p71 = v568;
                  break;
                }
                let v569 = f32(v560);
                let v570 = v569 * 5.9604645E-8f;
                let v571 = bitcast<u32>(v570);
                let v572 = v571 | v557;
                let v573 = bitcast<f32>(v572);
                p71 = v573;
                break;
              }
              let v574 = v559 + 112u;
              let v575 = v574 << 23u;
              let v576 = v557 | v575;
              let v577 = v560 << 13u;
              let v578 = v576 | v577;
              let v579 = bitcast<f32>(v578);
              p71 = v579;
              break;
            }
            p72 = p71;
            break;
          }
          let v580 = (v282 == 2u);
          if v580 {
            let v581 = p70 << 16u;
            let v582 = bitcast<f32>(v581);
            p72 = v582;
            break;
          }
          let v583 = bitcast<f32>(p70);
          p72 = v583;
          break;
        }
        if v349 {
          p73 = p72;
        } else {
          let v584 = p72 - p4;
          p73 = v584;
        }
        let v585 = p73 * v278;
        if v353 {
          let v586 = np[2][0];
          let v587 = v586 + v527;
          loop {
            if v283 {
              p74 = v283;
            } else {
              let v588 = (v282 == 2u);
              p74 = v588;
            }
            if p74 {
              p76 = 2u;
              break;
            }
            let v589 = (v282 == 6u);
            if v589 {
              p75 = v589;
            } else {
              let v590 = (v282 == 7u);
              p75 = v590;
            }
            if p75 {
              p76 = 1u;
              break;
            }
            let v591 = (v282 == 5u);
            if v591 {
              p76 = 8u;
              break;
            }
            p76 = 4u;
            break;
          }
          loop {
            let v592 = (p76 == 4u);
            if v592 {
              let v593 = v587 * 4u;
              let v594 = v593 >> 2u;
              let v595 = NS[(v594 * 4u) >> 2u];
              p77 = v595;
              break;
            }
            let v596 = (p76 == 2u);
            if v596 {
              let v597 = v587 >> 1u;
              let v598 = v597 * 4u;
              let v599 = v598 >> 2u;
              let v600 = NS[(v599 * 4u) >> 2u];
              let v601 = v587 & 1u;
              let v602 = v601 * 16u;
              let v603 = v602 & 31u;
              let v604 = v600 >> v603;
              let v605 = v604 & 65535u;
              p77 = v605;
              break;
            }
            let v606 = v587 >> 2u;
            let v607 = v606 * 4u;
            let v608 = v607 >> 2u;
            let v609 = NS[(v608 * 4u) >> 2u];
            let v610 = v587 & 3u;
            let v611 = v610 * 8u;
            let v612 = v611 & 31u;
            let v613 = v609 >> v612;
            let v614 = v613 & 255u;
            p77 = v614;
            break;
          }
          loop {
            if v283 {
              loop {
                let v615 = p77 & 32768u;
                let v616 = v615 << 16u;
                let v617 = p77 >> 10u;
                let v618 = v617 & 31u;
                let v619 = p77 & 1023u;
                let v620 = (v618 == 31u);
                if v620 {
                  let v621 = v616 | 2139095040u;
                  let v622 = v619 << 13u;
                  let v623 = v621 | v622;
                  let v624 = bitcast<f32>(v623);
                  p78 = v624;
                  break;
                }
                let v625 = (v618 == 0u);
                if v625 {
                  let v626 = (v619 == 0u);
                  if v626 {
                    let v627 = bitcast<f32>(v616);
                    p78 = v627;
                    break;
                  }
                  let v628 = f32(v619);
                  let v629 = v628 * 5.9604645E-8f;
                  let v630 = bitcast<u32>(v629);
                  let v631 = v630 | v616;
                  let v632 = bitcast<f32>(v631);
                  p78 = v632;
                  break;
                }
                let v633 = v618 + 112u;
                let v634 = v633 << 23u;
                let v635 = v616 | v634;
                let v636 = v619 << 13u;
                let v637 = v635 | v636;
                let v638 = bitcast<f32>(v637);
                p78 = v638;
                break;
              }
              p79 = p78;
              break;
            }
            let v639 = (v282 == 2u);
            if v639 {
              let v640 = p77 << 16u;
              let v641 = bitcast<f32>(v640);
              p79 = v641;
              break;
            }
            let v642 = bitcast<f32>(p77);
            p79 = v642;
            break;
          }
          let v643 = v585 * p79;
          p80 = v643;
        } else {
          p80 = v585;
        }
        if v413 {
          p81 = v125;
        } else {
          p81 = v413;
        }
        if p81 {
          let v644 = np[2][1];
          let v645 = v644 + v527;
          loop {
            if v283 {
              p82 = v283;
            } else {
              let v646 = (v282 == 2u);
              p82 = v646;
            }
            if p82 {
              p84 = 2u;
              break;
            }
            let v647 = (v282 == 6u);
            if v647 {
              p83 = v647;
            } else {
              let v648 = (v282 == 7u);
              p83 = v648;
            }
            if p83 {
              p84 = 1u;
              break;
            }
            let v649 = (v282 == 5u);
            if v649 {
              p84 = 8u;
              break;
            }
            p84 = 4u;
            break;
          }
          loop {
            let v650 = (p84 == 4u);
            if v650 {
              let v651 = v645 * 4u;
              let v652 = v651 >> 2u;
              let v653 = NB[(v652 * 4u) >> 2u];
              p85 = v653;
              break;
            }
            let v654 = (p84 == 2u);
            if v654 {
              let v655 = v645 >> 1u;
              let v656 = v655 * 4u;
              let v657 = v656 >> 2u;
              let v658 = NB[(v657 * 4u) >> 2u];
              let v659 = v645 & 1u;
              let v660 = v659 * 16u;
              let v661 = v660 & 31u;
              let v662 = v658 >> v661;
              let v663 = v662 & 65535u;
              p85 = v663;
              break;
            }
            let v664 = v645 >> 2u;
            let v665 = v664 * 4u;
            let v666 = v665 >> 2u;
            let v667 = NB[(v666 * 4u) >> 2u];
            let v668 = v645 & 3u;
            let v669 = v668 * 8u;
            let v670 = v669 & 31u;
            let v671 = v667 >> v670;
            let v672 = v671 & 255u;
            p85 = v672;
            break;
          }
          loop {
            if v283 {
              loop {
                let v673 = p85 & 32768u;
                let v674 = v673 << 16u;
                let v675 = p85 >> 10u;
                let v676 = v675 & 31u;
                let v677 = p85 & 1023u;
                let v678 = (v676 == 31u);
                if v678 {
                  let v679 = v674 | 2139095040u;
                  let v680 = v677 << 13u;
                  let v681 = v679 | v680;
                  let v682 = bitcast<f32>(v681);
                  p86 = v682;
                  break;
                }
                let v683 = (v676 == 0u);
                if v683 {
                  let v684 = (v677 == 0u);
                  if v684 {
                    let v685 = bitcast<f32>(v674);
                    p86 = v685;
                    break;
                  }
                  let v686 = f32(v677);
                  let v687 = v686 * 5.9604645E-8f;
                  let v688 = bitcast<u32>(v687);
                  let v689 = v688 | v674;
                  let v690 = bitcast<f32>(v689);
                  p86 = v690;
                  break;
                }
                let v691 = v676 + 112u;
                let v692 = v691 << 23u;
                let v693 = v674 | v692;
                let v694 = v677 << 13u;
                let v695 = v693 | v694;
                let v696 = bitcast<f32>(v695);
                p86 = v696;
                break;
              }
              p87 = p86;
              break;
            }
            let v697 = (v282 == 2u);
            if v697 {
              let v698 = p85 << 16u;
              let v699 = bitcast<f32>(v698);
              p87 = v699;
              break;
            }
            let v700 = bitcast<f32>(p85);
            p87 = v700;
            break;
          }
          let v701 = p80 + p87;
          p88 = v701;
        } else {
          p88 = p80;
        }
        loop {
          if v283 {
            loop {
              let v702 = bitcast<u32>(p88);
              let v703 = v702 >> 16u;
              let v704 = v703 & 32768u;
              let v705 = v702 & 2147483647u;
              let v706 = (v705 > 2139095040u);
              if v706 {
                let v707 = v704 | 32256u;
                p97 = v707;
                break;
              }
              let v708 = (v705 >= 1199566848u);
              if v708 {
                let v709 = v704 | 31744u;
                p97 = v709;
                break;
              }
              let v710 = (v705 < 855638017u);
              if v710 {
                p97 = v704;
                break;
              }
              let v711 = v705 >> 23u;
              let v712 = (v711 < 113u);
              if v712 {
                let v713 = v705 & 8388607u;
                let v714 = v713 | 8388608u;
                let v715 = 126u - v711;
                let v716 = v715 & 31u;
                let v717 = v714 >> v716;
                let v718 = 1u << v716;
                let v719 = v718 - 1u;
                let v720 = v714 & v719;
                let v721 = v715 - 1u;
                let v722 = v721 & 31u;
                let v723 = 1u << v722;
                let v724 = (v720 > v723);
                if v724 {
                  p95 = v724;
                } else {
                  let v725 = (v720 == v723);
                  if v725 {
                    let v726 = v717 & 1u;
                    let v727 = (v726 != 0u);
                    p94 = v727;
                  } else {
                    p94 = v725;
                  }
                  p95 = p94;
                }
                if p95 {
                  let v728 = v717 + 1u;
                  p96 = v728;
                } else {
                  p96 = v717;
                }
                let v729 = v704 | p96;
                p97 = v729;
                break;
              }
              let v730 = v705 & 8388607u;
              let v731 = v711 - 112u;
              let v732 = v731 << 10u;
              let v733 = v730 >> 13u;
              let v734 = v732 | v733;
              let v735 = v730 & 8191u;
              let v736 = (v735 > 4096u);
              if v736 {
                p92 = v736;
              } else {
                let v737 = (v735 == 4096u);
                if v737 {
                  let v738 = v734 & 1u;
                  let v739 = (v738 != 0u);
                  p91 = v739;
                } else {
                  p91 = v737;
                }
                p92 = p91;
              }
              if p92 {
                let v740 = v734 + 1u;
                p93 = v740;
              } else {
                p93 = v734;
              }
              let v741 = v704 | p93;
              p97 = v741;
              break;
            }
            p98 = p97;
            break;
          }
          let v742 = (v282 == 2u);
          if v742 {
            loop {
              let v743 = bitcast<u32>(p88);
              let v744 = v743 & 2139095040u;
              let v745 = (v744 == 2139095040u);
              if v745 {
                let v746 = v743 & 8388607u;
                let v747 = (v746 != 0u);
                p89 = v747;
              } else {
                p89 = v745;
              }
              if p89 {
                let v748 = v743 >> 16u;
                let v749 = v748 | 64u;
                let v750 = v749 & 65535u;
                p90 = v750;
                break;
              }
              let v751 = v743 + 32767u;
              let v752 = v743 >> 16u;
              let v753 = v752 & 1u;
              let v754 = v751 + v753;
              let v755 = v754 >> 16u;
              p90 = v755;
              break;
            }
            p98 = p90;
            break;
          }
          let v756 = bitcast<u32>(p88);
          p98 = v756;
          break;
        }
        let v757 = v281 + p34;
        let v758 = v757 * 2u;
        let v759 = v758 >> 2u;
        let v760 = p98 << 16u;
        let v761 = p66 | v760;
        NO[(v759 * 4u) >> 2u] = v761;
        continuing {
          let v762 = p34 + 512u;
          p34 = v762;
        }
      }
      break;
    }
    p11 = v119;
    loop {
      let v763 = (p11 < v122);
      if !(v763) {
        break;
      }
      let v764 = v281 + p11;
      let v765 = v764 * 4u;
      let v766 = v765 >> 2u;
      let v767 = np[0][1];
      let v768 = v767 + v280;
      let v769 = v768 + p11;
      loop {
        if v283 {
          p12 = v283;
        } else {
          let v770 = (v282 == 2u);
          p12 = v770;
        }
        if p12 {
          p14 = 2u;
          break;
        }
        let v771 = (v282 == 6u);
        if v771 {
          p13 = v771;
        } else {
          let v772 = (v282 == 7u);
          p13 = v772;
        }
        if p13 {
          p14 = 1u;
          break;
        }
        let v773 = (v282 == 5u);
        if v773 {
          p14 = 8u;
          break;
        }
        p14 = 4u;
        break;
      }
      loop {
        let v774 = (p14 == 4u);
        if v774 {
          let v775 = v769 * 4u;
          let v776 = v775 >> 2u;
          let v777 = NX[(v776 * 4u) >> 2u];
          p15 = v777;
          break;
        }
        let v778 = (p14 == 2u);
        if v778 {
          let v779 = v769 >> 1u;
          let v780 = v779 * 4u;
          let v781 = v780 >> 2u;
          let v782 = NX[(v781 * 4u) >> 2u];
          let v783 = v769 & 1u;
          let v784 = v783 * 16u;
          let v785 = v784 & 31u;
          let v786 = v782 >> v785;
          let v787 = v786 & 65535u;
          p15 = v787;
          break;
        }
        let v788 = v769 >> 2u;
        let v789 = v788 * 4u;
        let v790 = v789 >> 2u;
        let v791 = NX[(v790 * 4u) >> 2u];
        let v792 = v769 & 3u;
        let v793 = v792 * 8u;
        let v794 = v793 & 31u;
        let v795 = v791 >> v794;
        let v796 = v795 & 255u;
        p15 = v796;
        break;
      }
      loop {
        if v283 {
          loop {
            let v797 = p15 & 32768u;
            let v798 = v797 << 16u;
            let v799 = p15 >> 10u;
            let v800 = v799 & 31u;
            let v801 = p15 & 1023u;
            let v802 = (v800 == 31u);
            if v802 {
              let v803 = v798 | 2139095040u;
              let v804 = v801 << 13u;
              let v805 = v803 | v804;
              let v806 = bitcast<f32>(v805);
              p16 = v806;
              break;
            }
            let v807 = (v800 == 0u);
            if v807 {
              let v808 = (v801 == 0u);
              if v808 {
                let v809 = bitcast<f32>(v798);
                p16 = v809;
                break;
              }
              let v810 = f32(v801);
              let v811 = v810 * 5.9604645E-8f;
              let v812 = bitcast<u32>(v811);
              let v813 = v812 | v798;
              let v814 = bitcast<f32>(v813);
              p16 = v814;
              break;
            }
            let v815 = v800 + 112u;
            let v816 = v815 << 23u;
            let v817 = v798 | v816;
            let v818 = v801 << 13u;
            let v819 = v817 | v818;
            let v820 = bitcast<f32>(v819);
            p16 = v820;
            break;
          }
          p17 = p16;
          break;
        }
        let v821 = (v282 == 2u);
        if v821 {
          let v822 = p15 << 16u;
          let v823 = bitcast<f32>(v822);
          p17 = v823;
          break;
        }
        let v824 = bitcast<f32>(p15);
        p17 = v824;
        break;
      }
      let v825 = (v124 != 0u);
      if v825 {
        p18 = p17;
      } else {
        let v826 = p17 - p4;
        p18 = v826;
      }
      let v827 = p18 * v278;
      let v828 = np[1][2];
      let v829 = (v828 != 0u);
      if v829 {
        let v830 = np[2][0];
        let v831 = v830 + p11;
        loop {
          if v283 {
            p19 = v283;
          } else {
            let v832 = (v282 == 2u);
            p19 = v832;
          }
          if p19 {
            p21 = 2u;
            break;
          }
          let v833 = (v282 == 6u);
          if v833 {
            p20 = v833;
          } else {
            let v834 = (v282 == 7u);
            p20 = v834;
          }
          if p20 {
            p21 = 1u;
            break;
          }
          let v835 = (v282 == 5u);
          if v835 {
            p21 = 8u;
            break;
          }
          p21 = 4u;
          break;
        }
        loop {
          let v836 = (p21 == 4u);
          if v836 {
            let v837 = v831 * 4u;
            let v838 = v837 >> 2u;
            let v839 = NS[(v838 * 4u) >> 2u];
            p22 = v839;
            break;
          }
          let v840 = (p21 == 2u);
          if v840 {
            let v841 = v831 >> 1u;
            let v842 = v841 * 4u;
            let v843 = v842 >> 2u;
            let v844 = NS[(v843 * 4u) >> 2u];
            let v845 = v831 & 1u;
            let v846 = v845 * 16u;
            let v847 = v846 & 31u;
            let v848 = v844 >> v847;
            let v849 = v848 & 65535u;
            p22 = v849;
            break;
          }
          let v850 = v831 >> 2u;
          let v851 = v850 * 4u;
          let v852 = v851 >> 2u;
          let v853 = NS[(v852 * 4u) >> 2u];
          let v854 = v831 & 3u;
          let v855 = v854 * 8u;
          let v856 = v855 & 31u;
          let v857 = v853 >> v856;
          let v858 = v857 & 255u;
          p22 = v858;
          break;
        }
        loop {
          if v283 {
            loop {
              let v859 = p22 & 32768u;
              let v860 = v859 << 16u;
              let v861 = p22 >> 10u;
              let v862 = v861 & 31u;
              let v863 = p22 & 1023u;
              let v864 = (v862 == 31u);
              if v864 {
                let v865 = v860 | 2139095040u;
                let v866 = v863 << 13u;
                let v867 = v865 | v866;
                let v868 = bitcast<f32>(v867);
                p23 = v868;
                break;
              }
              let v869 = (v862 == 0u);
              if v869 {
                let v870 = (v863 == 0u);
                if v870 {
                  let v871 = bitcast<f32>(v860);
                  p23 = v871;
                  break;
                }
                let v872 = f32(v863);
                let v873 = v872 * 5.9604645E-8f;
                let v874 = bitcast<u32>(v873);
                let v875 = v874 | v860;
                let v876 = bitcast<f32>(v875);
                p23 = v876;
                break;
              }
              let v877 = v862 + 112u;
              let v878 = v877 << 23u;
              let v879 = v860 | v878;
              let v880 = v863 << 13u;
              let v881 = v879 | v880;
              let v882 = bitcast<f32>(v881);
              p23 = v882;
              break;
            }
            p24 = p23;
            break;
          }
          let v883 = (v282 == 2u);
          if v883 {
            let v884 = p22 << 16u;
            let v885 = bitcast<f32>(v884);
            p24 = v885;
            break;
          }
          let v886 = bitcast<f32>(p22);
          p24 = v886;
          break;
        }
        let v887 = v827 * p24;
        p25 = v887;
      } else {
        p25 = v827;
      }
      let v888 = np[1][3];
      let v889 = (v888 != 0u);
      if v889 {
        p26 = v125;
      } else {
        p26 = v889;
      }
      if p26 {
        let v890 = np[2][1];
        let v891 = v890 + p11;
        loop {
          if v283 {
            p27 = v283;
          } else {
            let v892 = (v282 == 2u);
            p27 = v892;
          }
          if p27 {
            p29 = 2u;
            break;
          }
          let v893 = (v282 == 6u);
          if v893 {
            p28 = v893;
          } else {
            let v894 = (v282 == 7u);
            p28 = v894;
          }
          if p28 {
            p29 = 1u;
            break;
          }
          let v895 = (v282 == 5u);
          if v895 {
            p29 = 8u;
            break;
          }
          p29 = 4u;
          break;
        }
        loop {
          let v896 = (p29 == 4u);
          if v896 {
            let v897 = v891 * 4u;
            let v898 = v897 >> 2u;
            let v899 = NB[(v898 * 4u) >> 2u];
            p30 = v899;
            break;
          }
          let v900 = (p29 == 2u);
          if v900 {
            let v901 = v891 >> 1u;
            let v902 = v901 * 4u;
            let v903 = v902 >> 2u;
            let v904 = NB[(v903 * 4u) >> 2u];
            let v905 = v891 & 1u;
            let v906 = v905 * 16u;
            let v907 = v906 & 31u;
            let v908 = v904 >> v907;
            let v909 = v908 & 65535u;
            p30 = v909;
            break;
          }
          let v910 = v891 >> 2u;
          let v911 = v910 * 4u;
          let v912 = v911 >> 2u;
          let v913 = NB[(v912 * 4u) >> 2u];
          let v914 = v891 & 3u;
          let v915 = v914 * 8u;
          let v916 = v915 & 31u;
          let v917 = v913 >> v916;
          let v918 = v917 & 255u;
          p30 = v918;
          break;
        }
        loop {
          if v283 {
            loop {
              let v919 = p30 & 32768u;
              let v920 = v919 << 16u;
              let v921 = p30 >> 10u;
              let v922 = v921 & 31u;
              let v923 = p30 & 1023u;
              let v924 = (v922 == 31u);
              if v924 {
                let v925 = v920 | 2139095040u;
                let v926 = v923 << 13u;
                let v927 = v925 | v926;
                let v928 = bitcast<f32>(v927);
                p31 = v928;
                break;
              }
              let v929 = (v922 == 0u);
              if v929 {
                let v930 = (v923 == 0u);
                if v930 {
                  let v931 = bitcast<f32>(v920);
                  p31 = v931;
                  break;
                }
                let v932 = f32(v923);
                let v933 = v932 * 5.9604645E-8f;
                let v934 = bitcast<u32>(v933);
                let v935 = v934 | v920;
                let v936 = bitcast<f32>(v935);
                p31 = v936;
                break;
              }
              let v937 = v922 + 112u;
              let v938 = v937 << 23u;
              let v939 = v920 | v938;
              let v940 = v923 << 13u;
              let v941 = v939 | v940;
              let v942 = bitcast<f32>(v941);
              p31 = v942;
              break;
            }
            p32 = p31;
            break;
          }
          let v943 = (v282 == 2u);
          if v943 {
            let v944 = p30 << 16u;
            let v945 = bitcast<f32>(v944);
            p32 = v945;
            break;
          }
          let v946 = bitcast<f32>(p30);
          p32 = v946;
          break;
        }
        let v947 = p25 + p32;
        p33 = v947;
      } else {
        p33 = p25;
      }
      let v948 = bitcast<u32>(p33);
      NO[(v766 * 4u) >> 2u] = v948;
      continuing {
        let v949 = p11 + 256u;
        p11 = v949;
      }
    }
    break;
  }
  return;
}
