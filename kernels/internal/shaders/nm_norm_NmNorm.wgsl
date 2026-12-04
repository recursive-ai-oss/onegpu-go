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
  var v131: bool;
  var v204: bool;
  var v282: bool;
  let v111 = a_NmNorm_gid;
  let v112 = a_NmNorm_tid;
  loop {
    let v113 = v111[1];
    let v114 = np[2][3];
    let v115 = v113 * v114;
    let v116 = v111[0];
    let v117 = v115 + v116;
    let v118 = v112[0];
    let v119 = np[0][3];
    let v120 = (v117 >= v119);
    if v120 {
      break;
    }
    let v121 = np[1][0];
    let v122 = f32(v121);
    let v123 = np[1][1];
    let v124 = (v123 == 0u);
    if v124 {
      p1 = 0.0f;
      p2 = v118;
      loop {
        let v125 = (p2 < v121);
        if !(v125) {
          break;
        }
        let v126 = np[0][0];
        let v127 = np[0][1];
        let v128 = v117 * v121;
        let v129 = v127 + v128;
        let v130 = v129 + p2;
        loop {
          v131 = (v126 == 1u);
          if v131 {
            p106 = v131;
          } else {
            let v132 = (v126 == 2u);
            p106 = v132;
          }
          if p106 {
            p108 = 2u;
            break;
          }
          let v133 = (v126 == 6u);
          if v133 {
            p107 = v133;
          } else {
            let v134 = (v126 == 7u);
            p107 = v134;
          }
          if p107 {
            p108 = 1u;
            break;
          }
          let v135 = (v126 == 5u);
          if v135 {
            p108 = 8u;
            break;
          }
          p108 = 4u;
          break;
        }
        loop {
          let v136 = (p108 == 4u);
          if v136 {
            let v137 = v130 * 4u;
            let v138 = v137 >> 2u;
            let v139 = NX[(v138 * 4u) >> 2u];
            p109 = v139;
            break;
          }
          let v140 = (p108 == 2u);
          if v140 {
            let v141 = v130 >> 1u;
            let v142 = v141 * 4u;
            let v143 = v142 >> 2u;
            let v144 = NX[(v143 * 4u) >> 2u];
            let v145 = v130 & 1u;
            let v146 = v145 * 16u;
            let v147 = v146 & 31u;
            let v148 = v144 >> v147;
            let v149 = v148 & 65535u;
            p109 = v149;
            break;
          }
          let v150 = v130 >> 2u;
          let v151 = v150 * 4u;
          let v152 = v151 >> 2u;
          let v153 = NX[(v152 * 4u) >> 2u];
          let v154 = v130 & 3u;
          let v155 = v154 * 8u;
          let v156 = v155 & 31u;
          let v157 = v153 >> v156;
          let v158 = v157 & 255u;
          p109 = v158;
          break;
        }
        loop {
          if v131 {
            loop {
              let v159 = p109 & 32768u;
              let v160 = v159 << 16u;
              let v161 = p109 >> 10u;
              let v162 = v161 & 31u;
              let v163 = p109 & 1023u;
              let v164 = (v162 == 31u);
              if v164 {
                let v165 = v160 | 2139095040u;
                let v166 = v163 << 13u;
                let v167 = v165 | v166;
                let v168 = bitcast<f32>(v167);
                p110 = v168;
                break;
              }
              let v169 = (v162 == 0u);
              if v169 {
                let v170 = (v163 == 0u);
                if v170 {
                  let v171 = bitcast<f32>(v160);
                  p110 = v171;
                  break;
                }
                let v172 = f32(v163);
                let v173 = v172 * 5.9604645E-8f;
                let v174 = bitcast<u32>(v173);
                let v175 = v174 | v160;
                let v176 = bitcast<f32>(v175);
                p110 = v176;
                break;
              }
              let v177 = v162 + 112u;
              let v178 = v177 << 23u;
              let v179 = v160 | v178;
              let v180 = v163 << 13u;
              let v181 = v179 | v180;
              let v182 = bitcast<f32>(v181);
              p110 = v182;
              break;
            }
            p111 = p110;
            break;
          }
          let v183 = (v126 == 2u);
          if v183 {
            let v184 = p109 << 16u;
            let v185 = bitcast<f32>(v184);
            p111 = v185;
            break;
          }
          let v186 = bitcast<f32>(p109);
          p111 = v186;
          break;
        }
        let v187 = p1 + p111;
        continuing {
          let v188 = p2 + 256u;
          p1 = v187;
          p2 = v188;
        }
      }
      nsh[v118] = p1;
      workgroupBarrier();
      p3 = 128u;
      loop {
        let v189 = (p3 > 0u);
        if !(v189) {
          break;
        }
        let v190 = (v118 < p3);
        if v190 {
          let v191 = nsh[v118];
          let v192 = v118 + p3;
          let v193 = nsh[v192];
          let v194 = v191 + v193;
          nsh[v118] = v194;
        }
        workgroupBarrier();
        continuing {
          let v195 = p3 >> 1u;
          p3 = v195;
        }
      }
      let v196 = nsh[0];
      workgroupBarrier();
      let v197 = v196 / v122;
      p4 = v197;
    } else {
      p4 = 0.0f;
    }
    p5 = 0.0f;
    p6 = v118;
    loop {
      let v198 = (p6 < v121);
      if !(v198) {
        break;
      }
      let v199 = np[0][0];
      let v200 = np[0][1];
      let v201 = v117 * v121;
      let v202 = v200 + v201;
      let v203 = v202 + p6;
      loop {
        v204 = (v199 == 1u);
        if v204 {
          p99 = v204;
        } else {
          let v205 = (v199 == 2u);
          p99 = v205;
        }
        if p99 {
          p101 = 2u;
          break;
        }
        let v206 = (v199 == 6u);
        if v206 {
          p100 = v206;
        } else {
          let v207 = (v199 == 7u);
          p100 = v207;
        }
        if p100 {
          p101 = 1u;
          break;
        }
        let v208 = (v199 == 5u);
        if v208 {
          p101 = 8u;
          break;
        }
        p101 = 4u;
        break;
      }
      loop {
        let v209 = (p101 == 4u);
        if v209 {
          let v210 = v203 * 4u;
          let v211 = v210 >> 2u;
          let v212 = NX[(v211 * 4u) >> 2u];
          p102 = v212;
          break;
        }
        let v213 = (p101 == 2u);
        if v213 {
          let v214 = v203 >> 1u;
          let v215 = v214 * 4u;
          let v216 = v215 >> 2u;
          let v217 = NX[(v216 * 4u) >> 2u];
          let v218 = v203 & 1u;
          let v219 = v218 * 16u;
          let v220 = v219 & 31u;
          let v221 = v217 >> v220;
          let v222 = v221 & 65535u;
          p102 = v222;
          break;
        }
        let v223 = v203 >> 2u;
        let v224 = v223 * 4u;
        let v225 = v224 >> 2u;
        let v226 = NX[(v225 * 4u) >> 2u];
        let v227 = v203 & 3u;
        let v228 = v227 * 8u;
        let v229 = v228 & 31u;
        let v230 = v226 >> v229;
        let v231 = v230 & 255u;
        p102 = v231;
        break;
      }
      loop {
        if v204 {
          loop {
            let v232 = p102 & 32768u;
            let v233 = v232 << 16u;
            let v234 = p102 >> 10u;
            let v235 = v234 & 31u;
            let v236 = p102 & 1023u;
            let v237 = (v235 == 31u);
            if v237 {
              let v238 = v233 | 2139095040u;
              let v239 = v236 << 13u;
              let v240 = v238 | v239;
              let v241 = bitcast<f32>(v240);
              p103 = v241;
              break;
            }
            let v242 = (v235 == 0u);
            if v242 {
              let v243 = (v236 == 0u);
              if v243 {
                let v244 = bitcast<f32>(v233);
                p103 = v244;
                break;
              }
              let v245 = f32(v236);
              let v246 = v245 * 5.9604645E-8f;
              let v247 = bitcast<u32>(v246);
              let v248 = v247 | v233;
              let v249 = bitcast<f32>(v248);
              p103 = v249;
              break;
            }
            let v250 = v235 + 112u;
            let v251 = v250 << 23u;
            let v252 = v233 | v251;
            let v253 = v236 << 13u;
            let v254 = v252 | v253;
            let v255 = bitcast<f32>(v254);
            p103 = v255;
            break;
          }
          p104 = p103;
          break;
        }
        let v256 = (v199 == 2u);
        if v256 {
          let v257 = p102 << 16u;
          let v258 = bitcast<f32>(v257);
          p104 = v258;
          break;
        }
        let v259 = bitcast<f32>(p102);
        p104 = v259;
        break;
      }
      let v260 = (v123 != 0u);
      if v260 {
        p105 = p104;
      } else {
        let v261 = p104 - p4;
        p105 = v261;
      }
      let v262 = p105 * p105;
      let v263 = p5 + v262;
      continuing {
        let v264 = p6 + 256u;
        p5 = v263;
        p6 = v264;
      }
    }
    nsh[v118] = p5;
    workgroupBarrier();
    p7 = 128u;
    loop {
      let v265 = (p7 > 0u);
      if !(v265) {
        break;
      }
      let v266 = (v118 < p7);
      if v266 {
        let v267 = nsh[v118];
        let v268 = v118 + p7;
        let v269 = nsh[v268];
        let v270 = v267 + v269;
        nsh[v118] = v270;
      }
      workgroupBarrier();
      continuing {
        let v271 = p7 >> 1u;
        p7 = v271;
      }
    }
    let v272 = nsh[0];
    workgroupBarrier();
    let v273 = v272 / v122;
    let v274 = bitcast<f32>(np[2][2]);
    let v275 = v273 + v274;
    let v276 = sqrt(v275);
    let v277 = 1.0f / v276;
    let v278 = np[0][2];
    let v279 = v117 * v121;
    let v280 = v278 + v279;
    let v281 = np[0][0];
    loop {
      v282 = (v281 == 1u);
      if v282 {
        p8 = v282;
      } else {
        let v283 = (v281 == 2u);
        p8 = v283;
      }
      if p8 {
        p10 = 2u;
        break;
      }
      let v284 = (v281 == 6u);
      if v284 {
        p9 = v284;
      } else {
        let v285 = (v281 == 7u);
        p9 = v285;
      }
      if p9 {
        p10 = 1u;
        break;
      }
      let v286 = (v281 == 5u);
      if v286 {
        p10 = 8u;
        break;
      }
      p10 = 4u;
      break;
    }
    let v287 = (p10 == 2u);
    if v287 {
      let v288 = 2u * v118;
      p34 = v288;
      loop {
        let v289 = (p34 < v121);
        if !(v289) {
          break;
        }
        let v290 = np[0][1];
        let v291 = v290 + v279;
        let v292 = v291 + p34;
        loop {
          if v282 {
            p35 = v282;
          } else {
            let v293 = (v281 == 2u);
            p35 = v293;
          }
          if p35 {
            p37 = 2u;
            break;
          }
          let v294 = (v281 == 6u);
          if v294 {
            p36 = v294;
          } else {
            let v295 = (v281 == 7u);
            p36 = v295;
          }
          if p36 {
            p37 = 1u;
            break;
          }
          let v296 = (v281 == 5u);
          if v296 {
            p37 = 8u;
            break;
          }
          p37 = 4u;
          break;
        }
        loop {
          let v297 = (p37 == 4u);
          if v297 {
            let v298 = v292 * 4u;
            let v299 = v298 >> 2u;
            let v300 = NX[(v299 * 4u) >> 2u];
            p38 = v300;
            break;
          }
          let v301 = (p37 == 2u);
          if v301 {
            let v302 = v292 >> 1u;
            let v303 = v302 * 4u;
            let v304 = v303 >> 2u;
            let v305 = NX[(v304 * 4u) >> 2u];
            let v306 = v292 & 1u;
            let v307 = v306 * 16u;
            let v308 = v307 & 31u;
            let v309 = v305 >> v308;
            let v310 = v309 & 65535u;
            p38 = v310;
            break;
          }
          let v311 = v292 >> 2u;
          let v312 = v311 * 4u;
          let v313 = v312 >> 2u;
          let v314 = NX[(v313 * 4u) >> 2u];
          let v315 = v292 & 3u;
          let v316 = v315 * 8u;
          let v317 = v316 & 31u;
          let v318 = v314 >> v317;
          let v319 = v318 & 255u;
          p38 = v319;
          break;
        }
        loop {
          if v282 {
            loop {
              let v320 = p38 & 32768u;
              let v321 = v320 << 16u;
              let v322 = p38 >> 10u;
              let v323 = v322 & 31u;
              let v324 = p38 & 1023u;
              let v325 = (v323 == 31u);
              if v325 {
                let v326 = v321 | 2139095040u;
                let v327 = v324 << 13u;
                let v328 = v326 | v327;
                let v329 = bitcast<f32>(v328);
                p39 = v329;
                break;
              }
              let v330 = (v323 == 0u);
              if v330 {
                let v331 = (v324 == 0u);
                if v331 {
                  let v332 = bitcast<f32>(v321);
                  p39 = v332;
                  break;
                }
                let v333 = f32(v324);
                let v334 = v333 * 5.9604645E-8f;
                let v335 = bitcast<u32>(v334);
                let v336 = v335 | v321;
                let v337 = bitcast<f32>(v336);
                p39 = v337;
                break;
              }
              let v338 = v323 + 112u;
              let v339 = v338 << 23u;
              let v340 = v321 | v339;
              let v341 = v324 << 13u;
              let v342 = v340 | v341;
              let v343 = bitcast<f32>(v342);
              p39 = v343;
              break;
            }
            p40 = p39;
            break;
          }
          let v344 = (v281 == 2u);
          if v344 {
            let v345 = p38 << 16u;
            let v346 = bitcast<f32>(v345);
            p40 = v346;
            break;
          }
          let v347 = bitcast<f32>(p38);
          p40 = v347;
          break;
        }
        let v348 = (v123 != 0u);
        if v348 {
          p41 = p40;
        } else {
          let v349 = p40 - p4;
          p41 = v349;
        }
        let v350 = p41 * v277;
        let v351 = np[1][2];
        let v352 = (v351 != 0u);
        if v352 {
          let v353 = np[2][0];
          let v354 = v353 + p34;
          loop {
            if v282 {
              p42 = v282;
            } else {
              let v355 = (v281 == 2u);
              p42 = v355;
            }
            if p42 {
              p44 = 2u;
              break;
            }
            let v356 = (v281 == 6u);
            if v356 {
              p43 = v356;
            } else {
              let v357 = (v281 == 7u);
              p43 = v357;
            }
            if p43 {
              p44 = 1u;
              break;
            }
            let v358 = (v281 == 5u);
            if v358 {
              p44 = 8u;
              break;
            }
            p44 = 4u;
            break;
          }
          loop {
            let v359 = (p44 == 4u);
            if v359 {
              let v360 = v354 * 4u;
              let v361 = v360 >> 2u;
              let v362 = NS[(v361 * 4u) >> 2u];
              p45 = v362;
              break;
            }
            let v363 = (p44 == 2u);
            if v363 {
              let v364 = v354 >> 1u;
              let v365 = v364 * 4u;
              let v366 = v365 >> 2u;
              let v367 = NS[(v366 * 4u) >> 2u];
              let v368 = v354 & 1u;
              let v369 = v368 * 16u;
              let v370 = v369 & 31u;
              let v371 = v367 >> v370;
              let v372 = v371 & 65535u;
              p45 = v372;
              break;
            }
            let v373 = v354 >> 2u;
            let v374 = v373 * 4u;
            let v375 = v374 >> 2u;
            let v376 = NS[(v375 * 4u) >> 2u];
            let v377 = v354 & 3u;
            let v378 = v377 * 8u;
            let v379 = v378 & 31u;
            let v380 = v376 >> v379;
            let v381 = v380 & 255u;
            p45 = v381;
            break;
          }
          loop {
            if v282 {
              loop {
                let v382 = p45 & 32768u;
                let v383 = v382 << 16u;
                let v384 = p45 >> 10u;
                let v385 = v384 & 31u;
                let v386 = p45 & 1023u;
                let v387 = (v385 == 31u);
                if v387 {
                  let v388 = v383 | 2139095040u;
                  let v389 = v386 << 13u;
                  let v390 = v388 | v389;
                  let v391 = bitcast<f32>(v390);
                  p46 = v391;
                  break;
                }
                let v392 = (v385 == 0u);
                if v392 {
                  let v393 = (v386 == 0u);
                  if v393 {
                    let v394 = bitcast<f32>(v383);
                    p46 = v394;
                    break;
                  }
                  let v395 = f32(v386);
                  let v396 = v395 * 5.9604645E-8f;
                  let v397 = bitcast<u32>(v396);
                  let v398 = v397 | v383;
                  let v399 = bitcast<f32>(v398);
                  p46 = v399;
                  break;
                }
                let v400 = v385 + 112u;
                let v401 = v400 << 23u;
                let v402 = v383 | v401;
                let v403 = v386 << 13u;
                let v404 = v402 | v403;
                let v405 = bitcast<f32>(v404);
                p46 = v405;
                break;
              }
              p47 = p46;
              break;
            }
            let v406 = (v281 == 2u);
            if v406 {
              let v407 = p45 << 16u;
              let v408 = bitcast<f32>(v407);
              p47 = v408;
              break;
            }
            let v409 = bitcast<f32>(p45);
            p47 = v409;
            break;
          }
          let v410 = v350 * p47;
          p48 = v410;
        } else {
          p48 = v350;
        }
        let v411 = np[1][3];
        let v412 = (v411 != 0u);
        if v412 {
          p49 = v124;
        } else {
          p49 = v412;
        }
        if p49 {
          let v413 = np[2][1];
          let v414 = v413 + p34;
          loop {
            if v282 {
              p50 = v282;
            } else {
              let v415 = (v281 == 2u);
              p50 = v415;
            }
            if p50 {
              p52 = 2u;
              break;
            }
            let v416 = (v281 == 6u);
            if v416 {
              p51 = v416;
            } else {
              let v417 = (v281 == 7u);
              p51 = v417;
            }
            if p51 {
              p52 = 1u;
              break;
            }
            let v418 = (v281 == 5u);
            if v418 {
              p52 = 8u;
              break;
            }
            p52 = 4u;
            break;
          }
          loop {
            let v419 = (p52 == 4u);
            if v419 {
              let v420 = v414 * 4u;
              let v421 = v420 >> 2u;
              let v422 = NB[(v421 * 4u) >> 2u];
              p53 = v422;
              break;
            }
            let v423 = (p52 == 2u);
            if v423 {
              let v424 = v414 >> 1u;
              let v425 = v424 * 4u;
              let v426 = v425 >> 2u;
              let v427 = NB[(v426 * 4u) >> 2u];
              let v428 = v414 & 1u;
              let v429 = v428 * 16u;
              let v430 = v429 & 31u;
              let v431 = v427 >> v430;
              let v432 = v431 & 65535u;
              p53 = v432;
              break;
            }
            let v433 = v414 >> 2u;
            let v434 = v433 * 4u;
            let v435 = v434 >> 2u;
            let v436 = NB[(v435 * 4u) >> 2u];
            let v437 = v414 & 3u;
            let v438 = v437 * 8u;
            let v439 = v438 & 31u;
            let v440 = v436 >> v439;
            let v441 = v440 & 255u;
            p53 = v441;
            break;
          }
          loop {
            if v282 {
              loop {
                let v442 = p53 & 32768u;
                let v443 = v442 << 16u;
                let v444 = p53 >> 10u;
                let v445 = v444 & 31u;
                let v446 = p53 & 1023u;
                let v447 = (v445 == 31u);
                if v447 {
                  let v448 = v443 | 2139095040u;
                  let v449 = v446 << 13u;
                  let v450 = v448 | v449;
                  let v451 = bitcast<f32>(v450);
                  p54 = v451;
                  break;
                }
                let v452 = (v445 == 0u);
                if v452 {
                  let v453 = (v446 == 0u);
                  if v453 {
                    let v454 = bitcast<f32>(v443);
                    p54 = v454;
                    break;
                  }
                  let v455 = f32(v446);
                  let v456 = v455 * 5.9604645E-8f;
                  let v457 = bitcast<u32>(v456);
                  let v458 = v457 | v443;
                  let v459 = bitcast<f32>(v458);
                  p54 = v459;
                  break;
                }
                let v460 = v445 + 112u;
                let v461 = v460 << 23u;
                let v462 = v443 | v461;
                let v463 = v446 << 13u;
                let v464 = v462 | v463;
                let v465 = bitcast<f32>(v464);
                p54 = v465;
                break;
              }
              p55 = p54;
              break;
            }
            let v466 = (v281 == 2u);
            if v466 {
              let v467 = p53 << 16u;
              let v468 = bitcast<f32>(v467);
              p55 = v468;
              break;
            }
            let v469 = bitcast<f32>(p53);
            p55 = v469;
            break;
          }
          let v470 = p48 + p55;
          p56 = v470;
        } else {
          p56 = p48;
        }
        loop {
          if v282 {
            loop {
              let v471 = bitcast<u32>(p56);
              let v472 = v471 >> 16u;
              let v473 = v472 & 32768u;
              let v474 = v471 & 2147483647u;
              let v475 = (v474 > 2139095040u);
              if v475 {
                let v476 = v473 | 32256u;
                p65 = v476;
                break;
              }
              let v477 = (v474 >= 1199566848u);
              if v477 {
                let v478 = v473 | 31744u;
                p65 = v478;
                break;
              }
              let v479 = (v474 < 855638017u);
              if v479 {
                p65 = v473;
                break;
              }
              let v480 = v474 >> 23u;
              let v481 = (v480 < 113u);
              if v481 {
                let v482 = v474 & 8388607u;
                let v483 = v482 | 8388608u;
                let v484 = 126u - v480;
                let v485 = v484 & 31u;
                let v486 = v483 >> v485;
                let v487 = 1u << v485;
                let v488 = v487 - 1u;
                let v489 = v483 & v488;
                let v490 = v484 - 1u;
                let v491 = v490 & 31u;
                let v492 = 1u << v491;
                let v493 = (v489 > v492);
                if v493 {
                  p63 = v493;
                } else {
                  let v494 = (v489 == v492);
                  if v494 {
                    let v495 = v486 & 1u;
                    let v496 = (v495 != 0u);
                    p62 = v496;
                  } else {
                    p62 = v494;
                  }
                  p63 = p62;
                }
                if p63 {
                  let v497 = v486 + 1u;
                  p64 = v497;
                } else {
                  p64 = v486;
                }
                let v498 = v473 | p64;
                p65 = v498;
                break;
              }
              let v499 = v474 & 8388607u;
              let v500 = v480 - 112u;
              let v501 = v500 << 10u;
              let v502 = v499 >> 13u;
              let v503 = v501 | v502;
              let v504 = v499 & 8191u;
              let v505 = (v504 > 4096u);
              if v505 {
                p60 = v505;
              } else {
                let v506 = (v504 == 4096u);
                if v506 {
                  let v507 = v503 & 1u;
                  let v508 = (v507 != 0u);
                  p59 = v508;
                } else {
                  p59 = v506;
                }
                p60 = p59;
              }
              if p60 {
                let v509 = v503 + 1u;
                p61 = v509;
              } else {
                p61 = v503;
              }
              let v510 = v473 | p61;
              p65 = v510;
              break;
            }
            p66 = p65;
            break;
          }
          let v511 = (v281 == 2u);
          if v511 {
            loop {
              let v512 = bitcast<u32>(p56);
              let v513 = v512 & 2139095040u;
              let v514 = (v513 == 2139095040u);
              if v514 {
                let v515 = v512 & 8388607u;
                let v516 = (v515 != 0u);
                p57 = v516;
              } else {
                p57 = v514;
              }
              if p57 {
                let v517 = v512 >> 16u;
                let v518 = v517 | 64u;
                let v519 = v518 & 65535u;
                p58 = v519;
                break;
              }
              let v520 = v512 + 32767u;
              let v521 = v512 >> 16u;
              let v522 = v521 & 1u;
              let v523 = v520 + v522;
              let v524 = v523 >> 16u;
              p58 = v524;
              break;
            }
            p66 = p58;
            break;
          }
          let v525 = bitcast<u32>(p56);
          p66 = v525;
          break;
        }
        let v526 = p34 + 1u;
        let v527 = v291 + v526;
        loop {
          if v282 {
            p67 = v282;
          } else {
            let v528 = (v281 == 2u);
            p67 = v528;
          }
          if p67 {
            p69 = 2u;
            break;
          }
          let v529 = (v281 == 6u);
          if v529 {
            p68 = v529;
          } else {
            let v530 = (v281 == 7u);
            p68 = v530;
          }
          if p68 {
            p69 = 1u;
            break;
          }
          let v531 = (v281 == 5u);
          if v531 {
            p69 = 8u;
            break;
          }
          p69 = 4u;
          break;
        }
        loop {
          let v532 = (p69 == 4u);
          if v532 {
            let v533 = v527 * 4u;
            let v534 = v533 >> 2u;
            let v535 = NX[(v534 * 4u) >> 2u];
            p70 = v535;
            break;
          }
          let v536 = (p69 == 2u);
          if v536 {
            let v537 = v527 >> 1u;
            let v538 = v537 * 4u;
            let v539 = v538 >> 2u;
            let v540 = NX[(v539 * 4u) >> 2u];
            let v541 = v527 & 1u;
            let v542 = v541 * 16u;
            let v543 = v542 & 31u;
            let v544 = v540 >> v543;
            let v545 = v544 & 65535u;
            p70 = v545;
            break;
          }
          let v546 = v527 >> 2u;
          let v547 = v546 * 4u;
          let v548 = v547 >> 2u;
          let v549 = NX[(v548 * 4u) >> 2u];
          let v550 = v527 & 3u;
          let v551 = v550 * 8u;
          let v552 = v551 & 31u;
          let v553 = v549 >> v552;
          let v554 = v553 & 255u;
          p70 = v554;
          break;
        }
        loop {
          if v282 {
            loop {
              let v555 = p70 & 32768u;
              let v556 = v555 << 16u;
              let v557 = p70 >> 10u;
              let v558 = v557 & 31u;
              let v559 = p70 & 1023u;
              let v560 = (v558 == 31u);
              if v560 {
                let v561 = v556 | 2139095040u;
                let v562 = v559 << 13u;
                let v563 = v561 | v562;
                let v564 = bitcast<f32>(v563);
                p71 = v564;
                break;
              }
              let v565 = (v558 == 0u);
              if v565 {
                let v566 = (v559 == 0u);
                if v566 {
                  let v567 = bitcast<f32>(v556);
                  p71 = v567;
                  break;
                }
                let v568 = f32(v559);
                let v569 = v568 * 5.9604645E-8f;
                let v570 = bitcast<u32>(v569);
                let v571 = v570 | v556;
                let v572 = bitcast<f32>(v571);
                p71 = v572;
                break;
              }
              let v573 = v558 + 112u;
              let v574 = v573 << 23u;
              let v575 = v556 | v574;
              let v576 = v559 << 13u;
              let v577 = v575 | v576;
              let v578 = bitcast<f32>(v577);
              p71 = v578;
              break;
            }
            p72 = p71;
            break;
          }
          let v579 = (v281 == 2u);
          if v579 {
            let v580 = p70 << 16u;
            let v581 = bitcast<f32>(v580);
            p72 = v581;
            break;
          }
          let v582 = bitcast<f32>(p70);
          p72 = v582;
          break;
        }
        if v348 {
          p73 = p72;
        } else {
          let v583 = p72 - p4;
          p73 = v583;
        }
        let v584 = p73 * v277;
        if v352 {
          let v585 = np[2][0];
          let v586 = v585 + v526;
          loop {
            if v282 {
              p74 = v282;
            } else {
              let v587 = (v281 == 2u);
              p74 = v587;
            }
            if p74 {
              p76 = 2u;
              break;
            }
            let v588 = (v281 == 6u);
            if v588 {
              p75 = v588;
            } else {
              let v589 = (v281 == 7u);
              p75 = v589;
            }
            if p75 {
              p76 = 1u;
              break;
            }
            let v590 = (v281 == 5u);
            if v590 {
              p76 = 8u;
              break;
            }
            p76 = 4u;
            break;
          }
          loop {
            let v591 = (p76 == 4u);
            if v591 {
              let v592 = v586 * 4u;
              let v593 = v592 >> 2u;
              let v594 = NS[(v593 * 4u) >> 2u];
              p77 = v594;
              break;
            }
            let v595 = (p76 == 2u);
            if v595 {
              let v596 = v586 >> 1u;
              let v597 = v596 * 4u;
              let v598 = v597 >> 2u;
              let v599 = NS[(v598 * 4u) >> 2u];
              let v600 = v586 & 1u;
              let v601 = v600 * 16u;
              let v602 = v601 & 31u;
              let v603 = v599 >> v602;
              let v604 = v603 & 65535u;
              p77 = v604;
              break;
            }
            let v605 = v586 >> 2u;
            let v606 = v605 * 4u;
            let v607 = v606 >> 2u;
            let v608 = NS[(v607 * 4u) >> 2u];
            let v609 = v586 & 3u;
            let v610 = v609 * 8u;
            let v611 = v610 & 31u;
            let v612 = v608 >> v611;
            let v613 = v612 & 255u;
            p77 = v613;
            break;
          }
          loop {
            if v282 {
              loop {
                let v614 = p77 & 32768u;
                let v615 = v614 << 16u;
                let v616 = p77 >> 10u;
                let v617 = v616 & 31u;
                let v618 = p77 & 1023u;
                let v619 = (v617 == 31u);
                if v619 {
                  let v620 = v615 | 2139095040u;
                  let v621 = v618 << 13u;
                  let v622 = v620 | v621;
                  let v623 = bitcast<f32>(v622);
                  p78 = v623;
                  break;
                }
                let v624 = (v617 == 0u);
                if v624 {
                  let v625 = (v618 == 0u);
                  if v625 {
                    let v626 = bitcast<f32>(v615);
                    p78 = v626;
                    break;
                  }
                  let v627 = f32(v618);
                  let v628 = v627 * 5.9604645E-8f;
                  let v629 = bitcast<u32>(v628);
                  let v630 = v629 | v615;
                  let v631 = bitcast<f32>(v630);
                  p78 = v631;
                  break;
                }
                let v632 = v617 + 112u;
                let v633 = v632 << 23u;
                let v634 = v615 | v633;
                let v635 = v618 << 13u;
                let v636 = v634 | v635;
                let v637 = bitcast<f32>(v636);
                p78 = v637;
                break;
              }
              p79 = p78;
              break;
            }
            let v638 = (v281 == 2u);
            if v638 {
              let v639 = p77 << 16u;
              let v640 = bitcast<f32>(v639);
              p79 = v640;
              break;
            }
            let v641 = bitcast<f32>(p77);
            p79 = v641;
            break;
          }
          let v642 = v584 * p79;
          p80 = v642;
        } else {
          p80 = v584;
        }
        if v412 {
          p81 = v124;
        } else {
          p81 = v412;
        }
        if p81 {
          let v643 = np[2][1];
          let v644 = v643 + v526;
          loop {
            if v282 {
              p82 = v282;
            } else {
              let v645 = (v281 == 2u);
              p82 = v645;
            }
            if p82 {
              p84 = 2u;
              break;
            }
            let v646 = (v281 == 6u);
            if v646 {
              p83 = v646;
            } else {
              let v647 = (v281 == 7u);
              p83 = v647;
            }
            if p83 {
              p84 = 1u;
              break;
            }
            let v648 = (v281 == 5u);
            if v648 {
              p84 = 8u;
              break;
            }
            p84 = 4u;
            break;
          }
          loop {
            let v649 = (p84 == 4u);
            if v649 {
              let v650 = v644 * 4u;
              let v651 = v650 >> 2u;
              let v652 = NB[(v651 * 4u) >> 2u];
              p85 = v652;
              break;
            }
            let v653 = (p84 == 2u);
            if v653 {
              let v654 = v644 >> 1u;
              let v655 = v654 * 4u;
              let v656 = v655 >> 2u;
              let v657 = NB[(v656 * 4u) >> 2u];
              let v658 = v644 & 1u;
              let v659 = v658 * 16u;
              let v660 = v659 & 31u;
              let v661 = v657 >> v660;
              let v662 = v661 & 65535u;
              p85 = v662;
              break;
            }
            let v663 = v644 >> 2u;
            let v664 = v663 * 4u;
            let v665 = v664 >> 2u;
            let v666 = NB[(v665 * 4u) >> 2u];
            let v667 = v644 & 3u;
            let v668 = v667 * 8u;
            let v669 = v668 & 31u;
            let v670 = v666 >> v669;
            let v671 = v670 & 255u;
            p85 = v671;
            break;
          }
          loop {
            if v282 {
              loop {
                let v672 = p85 & 32768u;
                let v673 = v672 << 16u;
                let v674 = p85 >> 10u;
                let v675 = v674 & 31u;
                let v676 = p85 & 1023u;
                let v677 = (v675 == 31u);
                if v677 {
                  let v678 = v673 | 2139095040u;
                  let v679 = v676 << 13u;
                  let v680 = v678 | v679;
                  let v681 = bitcast<f32>(v680);
                  p86 = v681;
                  break;
                }
                let v682 = (v675 == 0u);
                if v682 {
                  let v683 = (v676 == 0u);
                  if v683 {
                    let v684 = bitcast<f32>(v673);
                    p86 = v684;
                    break;
                  }
                  let v685 = f32(v676);
                  let v686 = v685 * 5.9604645E-8f;
                  let v687 = bitcast<u32>(v686);
                  let v688 = v687 | v673;
                  let v689 = bitcast<f32>(v688);
                  p86 = v689;
                  break;
                }
                let v690 = v675 + 112u;
                let v691 = v690 << 23u;
                let v692 = v673 | v691;
                let v693 = v676 << 13u;
                let v694 = v692 | v693;
                let v695 = bitcast<f32>(v694);
                p86 = v695;
                break;
              }
              p87 = p86;
              break;
            }
            let v696 = (v281 == 2u);
            if v696 {
              let v697 = p85 << 16u;
              let v698 = bitcast<f32>(v697);
              p87 = v698;
              break;
            }
            let v699 = bitcast<f32>(p85);
            p87 = v699;
            break;
          }
          let v700 = p80 + p87;
          p88 = v700;
        } else {
          p88 = p80;
        }
        loop {
          if v282 {
            loop {
              let v701 = bitcast<u32>(p88);
              let v702 = v701 >> 16u;
              let v703 = v702 & 32768u;
              let v704 = v701 & 2147483647u;
              let v705 = (v704 > 2139095040u);
              if v705 {
                let v706 = v703 | 32256u;
                p97 = v706;
                break;
              }
              let v707 = (v704 >= 1199566848u);
              if v707 {
                let v708 = v703 | 31744u;
                p97 = v708;
                break;
              }
              let v709 = (v704 < 855638017u);
              if v709 {
                p97 = v703;
                break;
              }
              let v710 = v704 >> 23u;
              let v711 = (v710 < 113u);
              if v711 {
                let v712 = v704 & 8388607u;
                let v713 = v712 | 8388608u;
                let v714 = 126u - v710;
                let v715 = v714 & 31u;
                let v716 = v713 >> v715;
                let v717 = 1u << v715;
                let v718 = v717 - 1u;
                let v719 = v713 & v718;
                let v720 = v714 - 1u;
                let v721 = v720 & 31u;
                let v722 = 1u << v721;
                let v723 = (v719 > v722);
                if v723 {
                  p95 = v723;
                } else {
                  let v724 = (v719 == v722);
                  if v724 {
                    let v725 = v716 & 1u;
                    let v726 = (v725 != 0u);
                    p94 = v726;
                  } else {
                    p94 = v724;
                  }
                  p95 = p94;
                }
                if p95 {
                  let v727 = v716 + 1u;
                  p96 = v727;
                } else {
                  p96 = v716;
                }
                let v728 = v703 | p96;
                p97 = v728;
                break;
              }
              let v729 = v704 & 8388607u;
              let v730 = v710 - 112u;
              let v731 = v730 << 10u;
              let v732 = v729 >> 13u;
              let v733 = v731 | v732;
              let v734 = v729 & 8191u;
              let v735 = (v734 > 4096u);
              if v735 {
                p92 = v735;
              } else {
                let v736 = (v734 == 4096u);
                if v736 {
                  let v737 = v733 & 1u;
                  let v738 = (v737 != 0u);
                  p91 = v738;
                } else {
                  p91 = v736;
                }
                p92 = p91;
              }
              if p92 {
                let v739 = v733 + 1u;
                p93 = v739;
              } else {
                p93 = v733;
              }
              let v740 = v703 | p93;
              p97 = v740;
              break;
            }
            p98 = p97;
            break;
          }
          let v741 = (v281 == 2u);
          if v741 {
            loop {
              let v742 = bitcast<u32>(p88);
              let v743 = v742 & 2139095040u;
              let v744 = (v743 == 2139095040u);
              if v744 {
                let v745 = v742 & 8388607u;
                let v746 = (v745 != 0u);
                p89 = v746;
              } else {
                p89 = v744;
              }
              if p89 {
                let v747 = v742 >> 16u;
                let v748 = v747 | 64u;
                let v749 = v748 & 65535u;
                p90 = v749;
                break;
              }
              let v750 = v742 + 32767u;
              let v751 = v742 >> 16u;
              let v752 = v751 & 1u;
              let v753 = v750 + v752;
              let v754 = v753 >> 16u;
              p90 = v754;
              break;
            }
            p98 = p90;
            break;
          }
          let v755 = bitcast<u32>(p88);
          p98 = v755;
          break;
        }
        let v756 = v280 + p34;
        let v757 = v756 * 2u;
        let v758 = v757 >> 2u;
        let v759 = p98 << 16u;
        let v760 = p66 | v759;
        NO[(v758 * 4u) >> 2u] = v760;
        continuing {
          let v761 = p34 + 512u;
          p34 = v761;
        }
      }
      break;
    }
    p11 = v118;
    loop {
      let v762 = (p11 < v121);
      if !(v762) {
        break;
      }
      let v763 = v280 + p11;
      let v764 = v763 * 4u;
      let v765 = v764 >> 2u;
      let v766 = np[0][1];
      let v767 = v766 + v279;
      let v768 = v767 + p11;
      loop {
        if v282 {
          p12 = v282;
        } else {
          let v769 = (v281 == 2u);
          p12 = v769;
        }
        if p12 {
          p14 = 2u;
          break;
        }
        let v770 = (v281 == 6u);
        if v770 {
          p13 = v770;
        } else {
          let v771 = (v281 == 7u);
          p13 = v771;
        }
        if p13 {
          p14 = 1u;
          break;
        }
        let v772 = (v281 == 5u);
        if v772 {
          p14 = 8u;
          break;
        }
        p14 = 4u;
        break;
      }
      loop {
        let v773 = (p14 == 4u);
        if v773 {
          let v774 = v768 * 4u;
          let v775 = v774 >> 2u;
          let v776 = NX[(v775 * 4u) >> 2u];
          p15 = v776;
          break;
        }
        let v777 = (p14 == 2u);
        if v777 {
          let v778 = v768 >> 1u;
          let v779 = v778 * 4u;
          let v780 = v779 >> 2u;
          let v781 = NX[(v780 * 4u) >> 2u];
          let v782 = v768 & 1u;
          let v783 = v782 * 16u;
          let v784 = v783 & 31u;
          let v785 = v781 >> v784;
          let v786 = v785 & 65535u;
          p15 = v786;
          break;
        }
        let v787 = v768 >> 2u;
        let v788 = v787 * 4u;
        let v789 = v788 >> 2u;
        let v790 = NX[(v789 * 4u) >> 2u];
        let v791 = v768 & 3u;
        let v792 = v791 * 8u;
        let v793 = v792 & 31u;
        let v794 = v790 >> v793;
        let v795 = v794 & 255u;
        p15 = v795;
        break;
      }
      loop {
        if v282 {
          loop {
            let v796 = p15 & 32768u;
            let v797 = v796 << 16u;
            let v798 = p15 >> 10u;
            let v799 = v798 & 31u;
            let v800 = p15 & 1023u;
            let v801 = (v799 == 31u);
            if v801 {
              let v802 = v797 | 2139095040u;
              let v803 = v800 << 13u;
              let v804 = v802 | v803;
              let v805 = bitcast<f32>(v804);
              p16 = v805;
              break;
            }
            let v806 = (v799 == 0u);
            if v806 {
              let v807 = (v800 == 0u);
              if v807 {
                let v808 = bitcast<f32>(v797);
                p16 = v808;
                break;
              }
              let v809 = f32(v800);
              let v810 = v809 * 5.9604645E-8f;
              let v811 = bitcast<u32>(v810);
              let v812 = v811 | v797;
              let v813 = bitcast<f32>(v812);
              p16 = v813;
              break;
            }
            let v814 = v799 + 112u;
            let v815 = v814 << 23u;
            let v816 = v797 | v815;
            let v817 = v800 << 13u;
            let v818 = v816 | v817;
            let v819 = bitcast<f32>(v818);
            p16 = v819;
            break;
          }
          p17 = p16;
          break;
        }
        let v820 = (v281 == 2u);
        if v820 {
          let v821 = p15 << 16u;
          let v822 = bitcast<f32>(v821);
          p17 = v822;
          break;
        }
        let v823 = bitcast<f32>(p15);
        p17 = v823;
        break;
      }
      let v824 = (v123 != 0u);
      if v824 {
        p18 = p17;
      } else {
        let v825 = p17 - p4;
        p18 = v825;
      }
      let v826 = p18 * v277;
      let v827 = np[1][2];
      let v828 = (v827 != 0u);
      if v828 {
        let v829 = np[2][0];
        let v830 = v829 + p11;
        loop {
          if v282 {
            p19 = v282;
          } else {
            let v831 = (v281 == 2u);
            p19 = v831;
          }
          if p19 {
            p21 = 2u;
            break;
          }
          let v832 = (v281 == 6u);
          if v832 {
            p20 = v832;
          } else {
            let v833 = (v281 == 7u);
            p20 = v833;
          }
          if p20 {
            p21 = 1u;
            break;
          }
          let v834 = (v281 == 5u);
          if v834 {
            p21 = 8u;
            break;
          }
          p21 = 4u;
          break;
        }
        loop {
          let v835 = (p21 == 4u);
          if v835 {
            let v836 = v830 * 4u;
            let v837 = v836 >> 2u;
            let v838 = NS[(v837 * 4u) >> 2u];
            p22 = v838;
            break;
          }
          let v839 = (p21 == 2u);
          if v839 {
            let v840 = v830 >> 1u;
            let v841 = v840 * 4u;
            let v842 = v841 >> 2u;
            let v843 = NS[(v842 * 4u) >> 2u];
            let v844 = v830 & 1u;
            let v845 = v844 * 16u;
            let v846 = v845 & 31u;
            let v847 = v843 >> v846;
            let v848 = v847 & 65535u;
            p22 = v848;
            break;
          }
          let v849 = v830 >> 2u;
          let v850 = v849 * 4u;
          let v851 = v850 >> 2u;
          let v852 = NS[(v851 * 4u) >> 2u];
          let v853 = v830 & 3u;
          let v854 = v853 * 8u;
          let v855 = v854 & 31u;
          let v856 = v852 >> v855;
          let v857 = v856 & 255u;
          p22 = v857;
          break;
        }
        loop {
          if v282 {
            loop {
              let v858 = p22 & 32768u;
              let v859 = v858 << 16u;
              let v860 = p22 >> 10u;
              let v861 = v860 & 31u;
              let v862 = p22 & 1023u;
              let v863 = (v861 == 31u);
              if v863 {
                let v864 = v859 | 2139095040u;
                let v865 = v862 << 13u;
                let v866 = v864 | v865;
                let v867 = bitcast<f32>(v866);
                p23 = v867;
                break;
              }
              let v868 = (v861 == 0u);
              if v868 {
                let v869 = (v862 == 0u);
                if v869 {
                  let v870 = bitcast<f32>(v859);
                  p23 = v870;
                  break;
                }
                let v871 = f32(v862);
                let v872 = v871 * 5.9604645E-8f;
                let v873 = bitcast<u32>(v872);
                let v874 = v873 | v859;
                let v875 = bitcast<f32>(v874);
                p23 = v875;
                break;
              }
              let v876 = v861 + 112u;
              let v877 = v876 << 23u;
              let v878 = v859 | v877;
              let v879 = v862 << 13u;
              let v880 = v878 | v879;
              let v881 = bitcast<f32>(v880);
              p23 = v881;
              break;
            }
            p24 = p23;
            break;
          }
          let v882 = (v281 == 2u);
          if v882 {
            let v883 = p22 << 16u;
            let v884 = bitcast<f32>(v883);
            p24 = v884;
            break;
          }
          let v885 = bitcast<f32>(p22);
          p24 = v885;
          break;
        }
        let v886 = v826 * p24;
        p25 = v886;
      } else {
        p25 = v826;
      }
      let v887 = np[1][3];
      let v888 = (v887 != 0u);
      if v888 {
        p26 = v124;
      } else {
        p26 = v888;
      }
      if p26 {
        let v889 = np[2][1];
        let v890 = v889 + p11;
        loop {
          if v282 {
            p27 = v282;
          } else {
            let v891 = (v281 == 2u);
            p27 = v891;
          }
          if p27 {
            p29 = 2u;
            break;
          }
          let v892 = (v281 == 6u);
          if v892 {
            p28 = v892;
          } else {
            let v893 = (v281 == 7u);
            p28 = v893;
          }
          if p28 {
            p29 = 1u;
            break;
          }
          let v894 = (v281 == 5u);
          if v894 {
            p29 = 8u;
            break;
          }
          p29 = 4u;
          break;
        }
        loop {
          let v895 = (p29 == 4u);
          if v895 {
            let v896 = v890 * 4u;
            let v897 = v896 >> 2u;
            let v898 = NB[(v897 * 4u) >> 2u];
            p30 = v898;
            break;
          }
          let v899 = (p29 == 2u);
          if v899 {
            let v900 = v890 >> 1u;
            let v901 = v900 * 4u;
            let v902 = v901 >> 2u;
            let v903 = NB[(v902 * 4u) >> 2u];
            let v904 = v890 & 1u;
            let v905 = v904 * 16u;
            let v906 = v905 & 31u;
            let v907 = v903 >> v906;
            let v908 = v907 & 65535u;
            p30 = v908;
            break;
          }
          let v909 = v890 >> 2u;
          let v910 = v909 * 4u;
          let v911 = v910 >> 2u;
          let v912 = NB[(v911 * 4u) >> 2u];
          let v913 = v890 & 3u;
          let v914 = v913 * 8u;
          let v915 = v914 & 31u;
          let v916 = v912 >> v915;
          let v917 = v916 & 255u;
          p30 = v917;
          break;
        }
        loop {
          if v282 {
            loop {
              let v918 = p30 & 32768u;
              let v919 = v918 << 16u;
              let v920 = p30 >> 10u;
              let v921 = v920 & 31u;
              let v922 = p30 & 1023u;
              let v923 = (v921 == 31u);
              if v923 {
                let v924 = v919 | 2139095040u;
                let v925 = v922 << 13u;
                let v926 = v924 | v925;
                let v927 = bitcast<f32>(v926);
                p31 = v927;
                break;
              }
              let v928 = (v921 == 0u);
              if v928 {
                let v929 = (v922 == 0u);
                if v929 {
                  let v930 = bitcast<f32>(v919);
                  p31 = v930;
                  break;
                }
                let v931 = f32(v922);
                let v932 = v931 * 5.9604645E-8f;
                let v933 = bitcast<u32>(v932);
                let v934 = v933 | v919;
                let v935 = bitcast<f32>(v934);
                p31 = v935;
                break;
              }
              let v936 = v921 + 112u;
              let v937 = v936 << 23u;
              let v938 = v919 | v937;
              let v939 = v922 << 13u;
              let v940 = v938 | v939;
              let v941 = bitcast<f32>(v940);
              p31 = v941;
              break;
            }
            p32 = p31;
            break;
          }
          let v942 = (v281 == 2u);
          if v942 {
            let v943 = p30 << 16u;
            let v944 = bitcast<f32>(v943);
            p32 = v944;
            break;
          }
          let v945 = bitcast<f32>(p30);
          p32 = v945;
          break;
        }
        let v946 = p25 + p32;
        p33 = v946;
      } else {
        p33 = p25;
      }
      let v947 = bitcast<u32>(p33);
      NO[(v765 * 4u) >> 2u] = v947;
      continuing {
        let v948 = p11 + 256u;
        p11 = v948;
      }
    }
    break;
  }
  return;
}
