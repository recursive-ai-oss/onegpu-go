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
  var v129: bool;
  var v202: bool;
  var v280: bool;
  let v111 = a_NmNorm_gid;
  let v112 = a_NmNorm_tid;
  loop {
    let v113 = v111[1];
    let v114 = np[2][3];
    let v115 = v113 * v114;
    let v116 = v111[0];
    let v117 = v115 + v116;
    let v118 = v112[0];
    let v119 = np[1][0];
    let v120 = f32(v119);
    let v121 = np[1][1];
    let v122 = (v121 == 0u);
    if v122 {
      p1 = 0.0f;
      p2 = v118;
      loop {
        let v123 = (p2 < v119);
        if !(v123) {
          break;
        }
        let v124 = np[0][0];
        let v125 = np[0][1];
        let v126 = v117 * v119;
        let v127 = v125 + v126;
        let v128 = v127 + p2;
        loop {
          v129 = (v124 == 1u);
          if v129 {
            p106 = v129;
          } else {
            let v130 = (v124 == 2u);
            p106 = v130;
          }
          if p106 {
            p108 = 2u;
            break;
          }
          let v131 = (v124 == 6u);
          if v131 {
            p107 = v131;
          } else {
            let v132 = (v124 == 7u);
            p107 = v132;
          }
          if p107 {
            p108 = 1u;
            break;
          }
          let v133 = (v124 == 5u);
          if v133 {
            p108 = 8u;
            break;
          }
          p108 = 4u;
          break;
        }
        loop {
          let v134 = (p108 == 4u);
          if v134 {
            let v135 = v128 * 4u;
            let v136 = v135 >> 2u;
            let v137 = NX[(v136 * 4u) >> 2u];
            p109 = v137;
            break;
          }
          let v138 = (p108 == 2u);
          if v138 {
            let v139 = v128 >> 1u;
            let v140 = v139 * 4u;
            let v141 = v140 >> 2u;
            let v142 = NX[(v141 * 4u) >> 2u];
            let v143 = v128 & 1u;
            let v144 = v143 * 16u;
            let v145 = v144 & 31u;
            let v146 = v142 >> v145;
            let v147 = v146 & 65535u;
            p109 = v147;
            break;
          }
          let v148 = v128 >> 2u;
          let v149 = v148 * 4u;
          let v150 = v149 >> 2u;
          let v151 = NX[(v150 * 4u) >> 2u];
          let v152 = v128 & 3u;
          let v153 = v152 * 8u;
          let v154 = v153 & 31u;
          let v155 = v151 >> v154;
          let v156 = v155 & 255u;
          p109 = v156;
          break;
        }
        loop {
          if v129 {
            loop {
              let v157 = p109 & 32768u;
              let v158 = v157 << 16u;
              let v159 = p109 >> 10u;
              let v160 = v159 & 31u;
              let v161 = p109 & 1023u;
              let v162 = (v160 == 31u);
              if v162 {
                let v163 = v158 | 2139095040u;
                let v164 = v161 << 13u;
                let v165 = v163 | v164;
                let v166 = bitcast<f32>(v165);
                p110 = v166;
                break;
              }
              let v167 = (v160 == 0u);
              if v167 {
                let v168 = (v161 == 0u);
                if v168 {
                  let v169 = bitcast<f32>(v158);
                  p110 = v169;
                  break;
                }
                let v170 = f32(v161);
                let v171 = v170 * 5.9604645E-8f;
                let v172 = bitcast<u32>(v171);
                let v173 = v172 | v158;
                let v174 = bitcast<f32>(v173);
                p110 = v174;
                break;
              }
              let v175 = v160 + 112u;
              let v176 = v175 << 23u;
              let v177 = v158 | v176;
              let v178 = v161 << 13u;
              let v179 = v177 | v178;
              let v180 = bitcast<f32>(v179);
              p110 = v180;
              break;
            }
            p111 = p110;
            break;
          }
          let v181 = (v124 == 2u);
          if v181 {
            let v182 = p109 << 16u;
            let v183 = bitcast<f32>(v182);
            p111 = v183;
            break;
          }
          let v184 = bitcast<f32>(p109);
          p111 = v184;
          break;
        }
        let v185 = p1 + p111;
        continuing {
          let v186 = p2 + 256u;
          p1 = v185;
          p2 = v186;
        }
      }
      nsh[v118] = p1;
      workgroupBarrier();
      p3 = 128u;
      loop {
        let v187 = (p3 > 0u);
        if !(v187) {
          break;
        }
        let v188 = (v118 < p3);
        if v188 {
          let v189 = nsh[v118];
          let v190 = v118 + p3;
          let v191 = nsh[v190];
          let v192 = v189 + v191;
          nsh[v118] = v192;
        }
        workgroupBarrier();
        continuing {
          let v193 = p3 >> 1u;
          p3 = v193;
        }
      }
      let v194 = nsh[0];
      workgroupBarrier();
      let v195 = v194 / v120;
      p4 = v195;
    } else {
      p4 = 0.0f;
    }
    p5 = 0.0f;
    p6 = v118;
    loop {
      let v196 = (p6 < v119);
      if !(v196) {
        break;
      }
      let v197 = np[0][0];
      let v198 = np[0][1];
      let v199 = v117 * v119;
      let v200 = v198 + v199;
      let v201 = v200 + p6;
      loop {
        v202 = (v197 == 1u);
        if v202 {
          p99 = v202;
        } else {
          let v203 = (v197 == 2u);
          p99 = v203;
        }
        if p99 {
          p101 = 2u;
          break;
        }
        let v204 = (v197 == 6u);
        if v204 {
          p100 = v204;
        } else {
          let v205 = (v197 == 7u);
          p100 = v205;
        }
        if p100 {
          p101 = 1u;
          break;
        }
        let v206 = (v197 == 5u);
        if v206 {
          p101 = 8u;
          break;
        }
        p101 = 4u;
        break;
      }
      loop {
        let v207 = (p101 == 4u);
        if v207 {
          let v208 = v201 * 4u;
          let v209 = v208 >> 2u;
          let v210 = NX[(v209 * 4u) >> 2u];
          p102 = v210;
          break;
        }
        let v211 = (p101 == 2u);
        if v211 {
          let v212 = v201 >> 1u;
          let v213 = v212 * 4u;
          let v214 = v213 >> 2u;
          let v215 = NX[(v214 * 4u) >> 2u];
          let v216 = v201 & 1u;
          let v217 = v216 * 16u;
          let v218 = v217 & 31u;
          let v219 = v215 >> v218;
          let v220 = v219 & 65535u;
          p102 = v220;
          break;
        }
        let v221 = v201 >> 2u;
        let v222 = v221 * 4u;
        let v223 = v222 >> 2u;
        let v224 = NX[(v223 * 4u) >> 2u];
        let v225 = v201 & 3u;
        let v226 = v225 * 8u;
        let v227 = v226 & 31u;
        let v228 = v224 >> v227;
        let v229 = v228 & 255u;
        p102 = v229;
        break;
      }
      loop {
        if v202 {
          loop {
            let v230 = p102 & 32768u;
            let v231 = v230 << 16u;
            let v232 = p102 >> 10u;
            let v233 = v232 & 31u;
            let v234 = p102 & 1023u;
            let v235 = (v233 == 31u);
            if v235 {
              let v236 = v231 | 2139095040u;
              let v237 = v234 << 13u;
              let v238 = v236 | v237;
              let v239 = bitcast<f32>(v238);
              p103 = v239;
              break;
            }
            let v240 = (v233 == 0u);
            if v240 {
              let v241 = (v234 == 0u);
              if v241 {
                let v242 = bitcast<f32>(v231);
                p103 = v242;
                break;
              }
              let v243 = f32(v234);
              let v244 = v243 * 5.9604645E-8f;
              let v245 = bitcast<u32>(v244);
              let v246 = v245 | v231;
              let v247 = bitcast<f32>(v246);
              p103 = v247;
              break;
            }
            let v248 = v233 + 112u;
            let v249 = v248 << 23u;
            let v250 = v231 | v249;
            let v251 = v234 << 13u;
            let v252 = v250 | v251;
            let v253 = bitcast<f32>(v252);
            p103 = v253;
            break;
          }
          p104 = p103;
          break;
        }
        let v254 = (v197 == 2u);
        if v254 {
          let v255 = p102 << 16u;
          let v256 = bitcast<f32>(v255);
          p104 = v256;
          break;
        }
        let v257 = bitcast<f32>(p102);
        p104 = v257;
        break;
      }
      let v258 = (v121 != 0u);
      if v258 {
        p105 = p104;
      } else {
        let v259 = p104 - p4;
        p105 = v259;
      }
      let v260 = p105 * p105;
      let v261 = p5 + v260;
      continuing {
        let v262 = p6 + 256u;
        p5 = v261;
        p6 = v262;
      }
    }
    nsh[v118] = p5;
    workgroupBarrier();
    p7 = 128u;
    loop {
      let v263 = (p7 > 0u);
      if !(v263) {
        break;
      }
      let v264 = (v118 < p7);
      if v264 {
        let v265 = nsh[v118];
        let v266 = v118 + p7;
        let v267 = nsh[v266];
        let v268 = v265 + v267;
        nsh[v118] = v268;
      }
      workgroupBarrier();
      continuing {
        let v269 = p7 >> 1u;
        p7 = v269;
      }
    }
    let v270 = nsh[0];
    workgroupBarrier();
    let v271 = v270 / v120;
    let v272 = bitcast<f32>(np[2][2]);
    let v273 = v271 + v272;
    let v274 = sqrt(v273);
    let v275 = 1.0f / v274;
    let v276 = np[0][2];
    let v277 = v117 * v119;
    let v278 = v276 + v277;
    let v279 = np[0][0];
    loop {
      v280 = (v279 == 1u);
      if v280 {
        p8 = v280;
      } else {
        let v281 = (v279 == 2u);
        p8 = v281;
      }
      if p8 {
        p10 = 2u;
        break;
      }
      let v282 = (v279 == 6u);
      if v282 {
        p9 = v282;
      } else {
        let v283 = (v279 == 7u);
        p9 = v283;
      }
      if p9 {
        p10 = 1u;
        break;
      }
      let v284 = (v279 == 5u);
      if v284 {
        p10 = 8u;
        break;
      }
      p10 = 4u;
      break;
    }
    let v285 = (p10 == 2u);
    if v285 {
      let v286 = 2u * v118;
      p34 = v286;
      loop {
        let v287 = (p34 < v119);
        if !(v287) {
          break;
        }
        let v288 = np[0][1];
        let v289 = v288 + v277;
        let v290 = v289 + p34;
        loop {
          if v280 {
            p35 = v280;
          } else {
            let v291 = (v279 == 2u);
            p35 = v291;
          }
          if p35 {
            p37 = 2u;
            break;
          }
          let v292 = (v279 == 6u);
          if v292 {
            p36 = v292;
          } else {
            let v293 = (v279 == 7u);
            p36 = v293;
          }
          if p36 {
            p37 = 1u;
            break;
          }
          let v294 = (v279 == 5u);
          if v294 {
            p37 = 8u;
            break;
          }
          p37 = 4u;
          break;
        }
        loop {
          let v295 = (p37 == 4u);
          if v295 {
            let v296 = v290 * 4u;
            let v297 = v296 >> 2u;
            let v298 = NX[(v297 * 4u) >> 2u];
            p38 = v298;
            break;
          }
          let v299 = (p37 == 2u);
          if v299 {
            let v300 = v290 >> 1u;
            let v301 = v300 * 4u;
            let v302 = v301 >> 2u;
            let v303 = NX[(v302 * 4u) >> 2u];
            let v304 = v290 & 1u;
            let v305 = v304 * 16u;
            let v306 = v305 & 31u;
            let v307 = v303 >> v306;
            let v308 = v307 & 65535u;
            p38 = v308;
            break;
          }
          let v309 = v290 >> 2u;
          let v310 = v309 * 4u;
          let v311 = v310 >> 2u;
          let v312 = NX[(v311 * 4u) >> 2u];
          let v313 = v290 & 3u;
          let v314 = v313 * 8u;
          let v315 = v314 & 31u;
          let v316 = v312 >> v315;
          let v317 = v316 & 255u;
          p38 = v317;
          break;
        }
        loop {
          if v280 {
            loop {
              let v318 = p38 & 32768u;
              let v319 = v318 << 16u;
              let v320 = p38 >> 10u;
              let v321 = v320 & 31u;
              let v322 = p38 & 1023u;
              let v323 = (v321 == 31u);
              if v323 {
                let v324 = v319 | 2139095040u;
                let v325 = v322 << 13u;
                let v326 = v324 | v325;
                let v327 = bitcast<f32>(v326);
                p39 = v327;
                break;
              }
              let v328 = (v321 == 0u);
              if v328 {
                let v329 = (v322 == 0u);
                if v329 {
                  let v330 = bitcast<f32>(v319);
                  p39 = v330;
                  break;
                }
                let v331 = f32(v322);
                let v332 = v331 * 5.9604645E-8f;
                let v333 = bitcast<u32>(v332);
                let v334 = v333 | v319;
                let v335 = bitcast<f32>(v334);
                p39 = v335;
                break;
              }
              let v336 = v321 + 112u;
              let v337 = v336 << 23u;
              let v338 = v319 | v337;
              let v339 = v322 << 13u;
              let v340 = v338 | v339;
              let v341 = bitcast<f32>(v340);
              p39 = v341;
              break;
            }
            p40 = p39;
            break;
          }
          let v342 = (v279 == 2u);
          if v342 {
            let v343 = p38 << 16u;
            let v344 = bitcast<f32>(v343);
            p40 = v344;
            break;
          }
          let v345 = bitcast<f32>(p38);
          p40 = v345;
          break;
        }
        let v346 = (v121 != 0u);
        if v346 {
          p41 = p40;
        } else {
          let v347 = p40 - p4;
          p41 = v347;
        }
        let v348 = p41 * v275;
        let v349 = np[1][2];
        let v350 = (v349 != 0u);
        if v350 {
          let v351 = np[2][0];
          let v352 = v351 + p34;
          loop {
            if v280 {
              p42 = v280;
            } else {
              let v353 = (v279 == 2u);
              p42 = v353;
            }
            if p42 {
              p44 = 2u;
              break;
            }
            let v354 = (v279 == 6u);
            if v354 {
              p43 = v354;
            } else {
              let v355 = (v279 == 7u);
              p43 = v355;
            }
            if p43 {
              p44 = 1u;
              break;
            }
            let v356 = (v279 == 5u);
            if v356 {
              p44 = 8u;
              break;
            }
            p44 = 4u;
            break;
          }
          loop {
            let v357 = (p44 == 4u);
            if v357 {
              let v358 = v352 * 4u;
              let v359 = v358 >> 2u;
              let v360 = NS[(v359 * 4u) >> 2u];
              p45 = v360;
              break;
            }
            let v361 = (p44 == 2u);
            if v361 {
              let v362 = v352 >> 1u;
              let v363 = v362 * 4u;
              let v364 = v363 >> 2u;
              let v365 = NS[(v364 * 4u) >> 2u];
              let v366 = v352 & 1u;
              let v367 = v366 * 16u;
              let v368 = v367 & 31u;
              let v369 = v365 >> v368;
              let v370 = v369 & 65535u;
              p45 = v370;
              break;
            }
            let v371 = v352 >> 2u;
            let v372 = v371 * 4u;
            let v373 = v372 >> 2u;
            let v374 = NS[(v373 * 4u) >> 2u];
            let v375 = v352 & 3u;
            let v376 = v375 * 8u;
            let v377 = v376 & 31u;
            let v378 = v374 >> v377;
            let v379 = v378 & 255u;
            p45 = v379;
            break;
          }
          loop {
            if v280 {
              loop {
                let v380 = p45 & 32768u;
                let v381 = v380 << 16u;
                let v382 = p45 >> 10u;
                let v383 = v382 & 31u;
                let v384 = p45 & 1023u;
                let v385 = (v383 == 31u);
                if v385 {
                  let v386 = v381 | 2139095040u;
                  let v387 = v384 << 13u;
                  let v388 = v386 | v387;
                  let v389 = bitcast<f32>(v388);
                  p46 = v389;
                  break;
                }
                let v390 = (v383 == 0u);
                if v390 {
                  let v391 = (v384 == 0u);
                  if v391 {
                    let v392 = bitcast<f32>(v381);
                    p46 = v392;
                    break;
                  }
                  let v393 = f32(v384);
                  let v394 = v393 * 5.9604645E-8f;
                  let v395 = bitcast<u32>(v394);
                  let v396 = v395 | v381;
                  let v397 = bitcast<f32>(v396);
                  p46 = v397;
                  break;
                }
                let v398 = v383 + 112u;
                let v399 = v398 << 23u;
                let v400 = v381 | v399;
                let v401 = v384 << 13u;
                let v402 = v400 | v401;
                let v403 = bitcast<f32>(v402);
                p46 = v403;
                break;
              }
              p47 = p46;
              break;
            }
            let v404 = (v279 == 2u);
            if v404 {
              let v405 = p45 << 16u;
              let v406 = bitcast<f32>(v405);
              p47 = v406;
              break;
            }
            let v407 = bitcast<f32>(p45);
            p47 = v407;
            break;
          }
          let v408 = v348 * p47;
          p48 = v408;
        } else {
          p48 = v348;
        }
        let v409 = np[1][3];
        let v410 = (v409 != 0u);
        if v410 {
          p49 = v122;
        } else {
          p49 = v410;
        }
        if p49 {
          let v411 = np[2][1];
          let v412 = v411 + p34;
          loop {
            if v280 {
              p50 = v280;
            } else {
              let v413 = (v279 == 2u);
              p50 = v413;
            }
            if p50 {
              p52 = 2u;
              break;
            }
            let v414 = (v279 == 6u);
            if v414 {
              p51 = v414;
            } else {
              let v415 = (v279 == 7u);
              p51 = v415;
            }
            if p51 {
              p52 = 1u;
              break;
            }
            let v416 = (v279 == 5u);
            if v416 {
              p52 = 8u;
              break;
            }
            p52 = 4u;
            break;
          }
          loop {
            let v417 = (p52 == 4u);
            if v417 {
              let v418 = v412 * 4u;
              let v419 = v418 >> 2u;
              let v420 = NB[(v419 * 4u) >> 2u];
              p53 = v420;
              break;
            }
            let v421 = (p52 == 2u);
            if v421 {
              let v422 = v412 >> 1u;
              let v423 = v422 * 4u;
              let v424 = v423 >> 2u;
              let v425 = NB[(v424 * 4u) >> 2u];
              let v426 = v412 & 1u;
              let v427 = v426 * 16u;
              let v428 = v427 & 31u;
              let v429 = v425 >> v428;
              let v430 = v429 & 65535u;
              p53 = v430;
              break;
            }
            let v431 = v412 >> 2u;
            let v432 = v431 * 4u;
            let v433 = v432 >> 2u;
            let v434 = NB[(v433 * 4u) >> 2u];
            let v435 = v412 & 3u;
            let v436 = v435 * 8u;
            let v437 = v436 & 31u;
            let v438 = v434 >> v437;
            let v439 = v438 & 255u;
            p53 = v439;
            break;
          }
          loop {
            if v280 {
              loop {
                let v440 = p53 & 32768u;
                let v441 = v440 << 16u;
                let v442 = p53 >> 10u;
                let v443 = v442 & 31u;
                let v444 = p53 & 1023u;
                let v445 = (v443 == 31u);
                if v445 {
                  let v446 = v441 | 2139095040u;
                  let v447 = v444 << 13u;
                  let v448 = v446 | v447;
                  let v449 = bitcast<f32>(v448);
                  p54 = v449;
                  break;
                }
                let v450 = (v443 == 0u);
                if v450 {
                  let v451 = (v444 == 0u);
                  if v451 {
                    let v452 = bitcast<f32>(v441);
                    p54 = v452;
                    break;
                  }
                  let v453 = f32(v444);
                  let v454 = v453 * 5.9604645E-8f;
                  let v455 = bitcast<u32>(v454);
                  let v456 = v455 | v441;
                  let v457 = bitcast<f32>(v456);
                  p54 = v457;
                  break;
                }
                let v458 = v443 + 112u;
                let v459 = v458 << 23u;
                let v460 = v441 | v459;
                let v461 = v444 << 13u;
                let v462 = v460 | v461;
                let v463 = bitcast<f32>(v462);
                p54 = v463;
                break;
              }
              p55 = p54;
              break;
            }
            let v464 = (v279 == 2u);
            if v464 {
              let v465 = p53 << 16u;
              let v466 = bitcast<f32>(v465);
              p55 = v466;
              break;
            }
            let v467 = bitcast<f32>(p53);
            p55 = v467;
            break;
          }
          let v468 = p48 + p55;
          p56 = v468;
        } else {
          p56 = p48;
        }
        loop {
          if v280 {
            loop {
              let v469 = bitcast<u32>(p56);
              let v470 = v469 >> 16u;
              let v471 = v470 & 32768u;
              let v472 = v469 & 2147483647u;
              let v473 = (v472 > 2139095040u);
              if v473 {
                let v474 = v471 | 32256u;
                p65 = v474;
                break;
              }
              let v475 = (v472 >= 1199566848u);
              if v475 {
                let v476 = v471 | 31744u;
                p65 = v476;
                break;
              }
              let v477 = (v472 < 855638017u);
              if v477 {
                p65 = v471;
                break;
              }
              let v478 = v472 >> 23u;
              let v479 = (v478 < 113u);
              if v479 {
                let v480 = v472 & 8388607u;
                let v481 = v480 | 8388608u;
                let v482 = 126u - v478;
                let v483 = v482 & 31u;
                let v484 = v481 >> v483;
                let v485 = 1u << v483;
                let v486 = v485 - 1u;
                let v487 = v481 & v486;
                let v488 = v482 - 1u;
                let v489 = v488 & 31u;
                let v490 = 1u << v489;
                let v491 = (v487 > v490);
                if v491 {
                  p63 = v491;
                } else {
                  let v492 = (v487 == v490);
                  if v492 {
                    let v493 = v484 & 1u;
                    let v494 = (v493 != 0u);
                    p62 = v494;
                  } else {
                    p62 = v492;
                  }
                  p63 = p62;
                }
                if p63 {
                  let v495 = v484 + 1u;
                  p64 = v495;
                } else {
                  p64 = v484;
                }
                let v496 = v471 | p64;
                p65 = v496;
                break;
              }
              let v497 = v472 & 8388607u;
              let v498 = v478 - 112u;
              let v499 = v498 << 10u;
              let v500 = v497 >> 13u;
              let v501 = v499 | v500;
              let v502 = v497 & 8191u;
              let v503 = (v502 > 4096u);
              if v503 {
                p60 = v503;
              } else {
                let v504 = (v502 == 4096u);
                if v504 {
                  let v505 = v501 & 1u;
                  let v506 = (v505 != 0u);
                  p59 = v506;
                } else {
                  p59 = v504;
                }
                p60 = p59;
              }
              if p60 {
                let v507 = v501 + 1u;
                p61 = v507;
              } else {
                p61 = v501;
              }
              let v508 = v471 | p61;
              p65 = v508;
              break;
            }
            p66 = p65;
            break;
          }
          let v509 = (v279 == 2u);
          if v509 {
            loop {
              let v510 = bitcast<u32>(p56);
              let v511 = v510 & 2139095040u;
              let v512 = (v511 == 2139095040u);
              if v512 {
                let v513 = v510 & 8388607u;
                let v514 = (v513 != 0u);
                p57 = v514;
              } else {
                p57 = v512;
              }
              if p57 {
                let v515 = v510 >> 16u;
                let v516 = v515 | 64u;
                let v517 = v516 & 65535u;
                p58 = v517;
                break;
              }
              let v518 = v510 + 32767u;
              let v519 = v510 >> 16u;
              let v520 = v519 & 1u;
              let v521 = v518 + v520;
              let v522 = v521 >> 16u;
              p58 = v522;
              break;
            }
            p66 = p58;
            break;
          }
          let v523 = bitcast<u32>(p56);
          p66 = v523;
          break;
        }
        let v524 = p34 + 1u;
        let v525 = v289 + v524;
        loop {
          if v280 {
            p67 = v280;
          } else {
            let v526 = (v279 == 2u);
            p67 = v526;
          }
          if p67 {
            p69 = 2u;
            break;
          }
          let v527 = (v279 == 6u);
          if v527 {
            p68 = v527;
          } else {
            let v528 = (v279 == 7u);
            p68 = v528;
          }
          if p68 {
            p69 = 1u;
            break;
          }
          let v529 = (v279 == 5u);
          if v529 {
            p69 = 8u;
            break;
          }
          p69 = 4u;
          break;
        }
        loop {
          let v530 = (p69 == 4u);
          if v530 {
            let v531 = v525 * 4u;
            let v532 = v531 >> 2u;
            let v533 = NX[(v532 * 4u) >> 2u];
            p70 = v533;
            break;
          }
          let v534 = (p69 == 2u);
          if v534 {
            let v535 = v525 >> 1u;
            let v536 = v535 * 4u;
            let v537 = v536 >> 2u;
            let v538 = NX[(v537 * 4u) >> 2u];
            let v539 = v525 & 1u;
            let v540 = v539 * 16u;
            let v541 = v540 & 31u;
            let v542 = v538 >> v541;
            let v543 = v542 & 65535u;
            p70 = v543;
            break;
          }
          let v544 = v525 >> 2u;
          let v545 = v544 * 4u;
          let v546 = v545 >> 2u;
          let v547 = NX[(v546 * 4u) >> 2u];
          let v548 = v525 & 3u;
          let v549 = v548 * 8u;
          let v550 = v549 & 31u;
          let v551 = v547 >> v550;
          let v552 = v551 & 255u;
          p70 = v552;
          break;
        }
        loop {
          if v280 {
            loop {
              let v553 = p70 & 32768u;
              let v554 = v553 << 16u;
              let v555 = p70 >> 10u;
              let v556 = v555 & 31u;
              let v557 = p70 & 1023u;
              let v558 = (v556 == 31u);
              if v558 {
                let v559 = v554 | 2139095040u;
                let v560 = v557 << 13u;
                let v561 = v559 | v560;
                let v562 = bitcast<f32>(v561);
                p71 = v562;
                break;
              }
              let v563 = (v556 == 0u);
              if v563 {
                let v564 = (v557 == 0u);
                if v564 {
                  let v565 = bitcast<f32>(v554);
                  p71 = v565;
                  break;
                }
                let v566 = f32(v557);
                let v567 = v566 * 5.9604645E-8f;
                let v568 = bitcast<u32>(v567);
                let v569 = v568 | v554;
                let v570 = bitcast<f32>(v569);
                p71 = v570;
                break;
              }
              let v571 = v556 + 112u;
              let v572 = v571 << 23u;
              let v573 = v554 | v572;
              let v574 = v557 << 13u;
              let v575 = v573 | v574;
              let v576 = bitcast<f32>(v575);
              p71 = v576;
              break;
            }
            p72 = p71;
            break;
          }
          let v577 = (v279 == 2u);
          if v577 {
            let v578 = p70 << 16u;
            let v579 = bitcast<f32>(v578);
            p72 = v579;
            break;
          }
          let v580 = bitcast<f32>(p70);
          p72 = v580;
          break;
        }
        if v346 {
          p73 = p72;
        } else {
          let v581 = p72 - p4;
          p73 = v581;
        }
        let v582 = p73 * v275;
        if v350 {
          let v583 = np[2][0];
          let v584 = v583 + v524;
          loop {
            if v280 {
              p74 = v280;
            } else {
              let v585 = (v279 == 2u);
              p74 = v585;
            }
            if p74 {
              p76 = 2u;
              break;
            }
            let v586 = (v279 == 6u);
            if v586 {
              p75 = v586;
            } else {
              let v587 = (v279 == 7u);
              p75 = v587;
            }
            if p75 {
              p76 = 1u;
              break;
            }
            let v588 = (v279 == 5u);
            if v588 {
              p76 = 8u;
              break;
            }
            p76 = 4u;
            break;
          }
          loop {
            let v589 = (p76 == 4u);
            if v589 {
              let v590 = v584 * 4u;
              let v591 = v590 >> 2u;
              let v592 = NS[(v591 * 4u) >> 2u];
              p77 = v592;
              break;
            }
            let v593 = (p76 == 2u);
            if v593 {
              let v594 = v584 >> 1u;
              let v595 = v594 * 4u;
              let v596 = v595 >> 2u;
              let v597 = NS[(v596 * 4u) >> 2u];
              let v598 = v584 & 1u;
              let v599 = v598 * 16u;
              let v600 = v599 & 31u;
              let v601 = v597 >> v600;
              let v602 = v601 & 65535u;
              p77 = v602;
              break;
            }
            let v603 = v584 >> 2u;
            let v604 = v603 * 4u;
            let v605 = v604 >> 2u;
            let v606 = NS[(v605 * 4u) >> 2u];
            let v607 = v584 & 3u;
            let v608 = v607 * 8u;
            let v609 = v608 & 31u;
            let v610 = v606 >> v609;
            let v611 = v610 & 255u;
            p77 = v611;
            break;
          }
          loop {
            if v280 {
              loop {
                let v612 = p77 & 32768u;
                let v613 = v612 << 16u;
                let v614 = p77 >> 10u;
                let v615 = v614 & 31u;
                let v616 = p77 & 1023u;
                let v617 = (v615 == 31u);
                if v617 {
                  let v618 = v613 | 2139095040u;
                  let v619 = v616 << 13u;
                  let v620 = v618 | v619;
                  let v621 = bitcast<f32>(v620);
                  p78 = v621;
                  break;
                }
                let v622 = (v615 == 0u);
                if v622 {
                  let v623 = (v616 == 0u);
                  if v623 {
                    let v624 = bitcast<f32>(v613);
                    p78 = v624;
                    break;
                  }
                  let v625 = f32(v616);
                  let v626 = v625 * 5.9604645E-8f;
                  let v627 = bitcast<u32>(v626);
                  let v628 = v627 | v613;
                  let v629 = bitcast<f32>(v628);
                  p78 = v629;
                  break;
                }
                let v630 = v615 + 112u;
                let v631 = v630 << 23u;
                let v632 = v613 | v631;
                let v633 = v616 << 13u;
                let v634 = v632 | v633;
                let v635 = bitcast<f32>(v634);
                p78 = v635;
                break;
              }
              p79 = p78;
              break;
            }
            let v636 = (v279 == 2u);
            if v636 {
              let v637 = p77 << 16u;
              let v638 = bitcast<f32>(v637);
              p79 = v638;
              break;
            }
            let v639 = bitcast<f32>(p77);
            p79 = v639;
            break;
          }
          let v640 = v582 * p79;
          p80 = v640;
        } else {
          p80 = v582;
        }
        if v410 {
          p81 = v122;
        } else {
          p81 = v410;
        }
        if p81 {
          let v641 = np[2][1];
          let v642 = v641 + v524;
          loop {
            if v280 {
              p82 = v280;
            } else {
              let v643 = (v279 == 2u);
              p82 = v643;
            }
            if p82 {
              p84 = 2u;
              break;
            }
            let v644 = (v279 == 6u);
            if v644 {
              p83 = v644;
            } else {
              let v645 = (v279 == 7u);
              p83 = v645;
            }
            if p83 {
              p84 = 1u;
              break;
            }
            let v646 = (v279 == 5u);
            if v646 {
              p84 = 8u;
              break;
            }
            p84 = 4u;
            break;
          }
          loop {
            let v647 = (p84 == 4u);
            if v647 {
              let v648 = v642 * 4u;
              let v649 = v648 >> 2u;
              let v650 = NB[(v649 * 4u) >> 2u];
              p85 = v650;
              break;
            }
            let v651 = (p84 == 2u);
            if v651 {
              let v652 = v642 >> 1u;
              let v653 = v652 * 4u;
              let v654 = v653 >> 2u;
              let v655 = NB[(v654 * 4u) >> 2u];
              let v656 = v642 & 1u;
              let v657 = v656 * 16u;
              let v658 = v657 & 31u;
              let v659 = v655 >> v658;
              let v660 = v659 & 65535u;
              p85 = v660;
              break;
            }
            let v661 = v642 >> 2u;
            let v662 = v661 * 4u;
            let v663 = v662 >> 2u;
            let v664 = NB[(v663 * 4u) >> 2u];
            let v665 = v642 & 3u;
            let v666 = v665 * 8u;
            let v667 = v666 & 31u;
            let v668 = v664 >> v667;
            let v669 = v668 & 255u;
            p85 = v669;
            break;
          }
          loop {
            if v280 {
              loop {
                let v670 = p85 & 32768u;
                let v671 = v670 << 16u;
                let v672 = p85 >> 10u;
                let v673 = v672 & 31u;
                let v674 = p85 & 1023u;
                let v675 = (v673 == 31u);
                if v675 {
                  let v676 = v671 | 2139095040u;
                  let v677 = v674 << 13u;
                  let v678 = v676 | v677;
                  let v679 = bitcast<f32>(v678);
                  p86 = v679;
                  break;
                }
                let v680 = (v673 == 0u);
                if v680 {
                  let v681 = (v674 == 0u);
                  if v681 {
                    let v682 = bitcast<f32>(v671);
                    p86 = v682;
                    break;
                  }
                  let v683 = f32(v674);
                  let v684 = v683 * 5.9604645E-8f;
                  let v685 = bitcast<u32>(v684);
                  let v686 = v685 | v671;
                  let v687 = bitcast<f32>(v686);
                  p86 = v687;
                  break;
                }
                let v688 = v673 + 112u;
                let v689 = v688 << 23u;
                let v690 = v671 | v689;
                let v691 = v674 << 13u;
                let v692 = v690 | v691;
                let v693 = bitcast<f32>(v692);
                p86 = v693;
                break;
              }
              p87 = p86;
              break;
            }
            let v694 = (v279 == 2u);
            if v694 {
              let v695 = p85 << 16u;
              let v696 = bitcast<f32>(v695);
              p87 = v696;
              break;
            }
            let v697 = bitcast<f32>(p85);
            p87 = v697;
            break;
          }
          let v698 = p80 + p87;
          p88 = v698;
        } else {
          p88 = p80;
        }
        loop {
          if v280 {
            loop {
              let v699 = bitcast<u32>(p88);
              let v700 = v699 >> 16u;
              let v701 = v700 & 32768u;
              let v702 = v699 & 2147483647u;
              let v703 = (v702 > 2139095040u);
              if v703 {
                let v704 = v701 | 32256u;
                p97 = v704;
                break;
              }
              let v705 = (v702 >= 1199566848u);
              if v705 {
                let v706 = v701 | 31744u;
                p97 = v706;
                break;
              }
              let v707 = (v702 < 855638017u);
              if v707 {
                p97 = v701;
                break;
              }
              let v708 = v702 >> 23u;
              let v709 = (v708 < 113u);
              if v709 {
                let v710 = v702 & 8388607u;
                let v711 = v710 | 8388608u;
                let v712 = 126u - v708;
                let v713 = v712 & 31u;
                let v714 = v711 >> v713;
                let v715 = 1u << v713;
                let v716 = v715 - 1u;
                let v717 = v711 & v716;
                let v718 = v712 - 1u;
                let v719 = v718 & 31u;
                let v720 = 1u << v719;
                let v721 = (v717 > v720);
                if v721 {
                  p95 = v721;
                } else {
                  let v722 = (v717 == v720);
                  if v722 {
                    let v723 = v714 & 1u;
                    let v724 = (v723 != 0u);
                    p94 = v724;
                  } else {
                    p94 = v722;
                  }
                  p95 = p94;
                }
                if p95 {
                  let v725 = v714 + 1u;
                  p96 = v725;
                } else {
                  p96 = v714;
                }
                let v726 = v701 | p96;
                p97 = v726;
                break;
              }
              let v727 = v702 & 8388607u;
              let v728 = v708 - 112u;
              let v729 = v728 << 10u;
              let v730 = v727 >> 13u;
              let v731 = v729 | v730;
              let v732 = v727 & 8191u;
              let v733 = (v732 > 4096u);
              if v733 {
                p92 = v733;
              } else {
                let v734 = (v732 == 4096u);
                if v734 {
                  let v735 = v731 & 1u;
                  let v736 = (v735 != 0u);
                  p91 = v736;
                } else {
                  p91 = v734;
                }
                p92 = p91;
              }
              if p92 {
                let v737 = v731 + 1u;
                p93 = v737;
              } else {
                p93 = v731;
              }
              let v738 = v701 | p93;
              p97 = v738;
              break;
            }
            p98 = p97;
            break;
          }
          let v739 = (v279 == 2u);
          if v739 {
            loop {
              let v740 = bitcast<u32>(p88);
              let v741 = v740 & 2139095040u;
              let v742 = (v741 == 2139095040u);
              if v742 {
                let v743 = v740 & 8388607u;
                let v744 = (v743 != 0u);
                p89 = v744;
              } else {
                p89 = v742;
              }
              if p89 {
                let v745 = v740 >> 16u;
                let v746 = v745 | 64u;
                let v747 = v746 & 65535u;
                p90 = v747;
                break;
              }
              let v748 = v740 + 32767u;
              let v749 = v740 >> 16u;
              let v750 = v749 & 1u;
              let v751 = v748 + v750;
              let v752 = v751 >> 16u;
              p90 = v752;
              break;
            }
            p98 = p90;
            break;
          }
          let v753 = bitcast<u32>(p88);
          p98 = v753;
          break;
        }
        let v754 = v278 + p34;
        let v755 = v754 * 2u;
        let v756 = v755 >> 2u;
        let v757 = p98 << 16u;
        let v758 = p66 | v757;
        NO[(v756 * 4u) >> 2u] = v758;
        continuing {
          let v759 = p34 + 512u;
          p34 = v759;
        }
      }
      break;
    }
    p11 = v118;
    loop {
      let v760 = (p11 < v119);
      if !(v760) {
        break;
      }
      let v761 = v278 + p11;
      let v762 = v761 * 4u;
      let v763 = v762 >> 2u;
      let v764 = np[0][1];
      let v765 = v764 + v277;
      let v766 = v765 + p11;
      loop {
        if v280 {
          p12 = v280;
        } else {
          let v767 = (v279 == 2u);
          p12 = v767;
        }
        if p12 {
          p14 = 2u;
          break;
        }
        let v768 = (v279 == 6u);
        if v768 {
          p13 = v768;
        } else {
          let v769 = (v279 == 7u);
          p13 = v769;
        }
        if p13 {
          p14 = 1u;
          break;
        }
        let v770 = (v279 == 5u);
        if v770 {
          p14 = 8u;
          break;
        }
        p14 = 4u;
        break;
      }
      loop {
        let v771 = (p14 == 4u);
        if v771 {
          let v772 = v766 * 4u;
          let v773 = v772 >> 2u;
          let v774 = NX[(v773 * 4u) >> 2u];
          p15 = v774;
          break;
        }
        let v775 = (p14 == 2u);
        if v775 {
          let v776 = v766 >> 1u;
          let v777 = v776 * 4u;
          let v778 = v777 >> 2u;
          let v779 = NX[(v778 * 4u) >> 2u];
          let v780 = v766 & 1u;
          let v781 = v780 * 16u;
          let v782 = v781 & 31u;
          let v783 = v779 >> v782;
          let v784 = v783 & 65535u;
          p15 = v784;
          break;
        }
        let v785 = v766 >> 2u;
        let v786 = v785 * 4u;
        let v787 = v786 >> 2u;
        let v788 = NX[(v787 * 4u) >> 2u];
        let v789 = v766 & 3u;
        let v790 = v789 * 8u;
        let v791 = v790 & 31u;
        let v792 = v788 >> v791;
        let v793 = v792 & 255u;
        p15 = v793;
        break;
      }
      loop {
        if v280 {
          loop {
            let v794 = p15 & 32768u;
            let v795 = v794 << 16u;
            let v796 = p15 >> 10u;
            let v797 = v796 & 31u;
            let v798 = p15 & 1023u;
            let v799 = (v797 == 31u);
            if v799 {
              let v800 = v795 | 2139095040u;
              let v801 = v798 << 13u;
              let v802 = v800 | v801;
              let v803 = bitcast<f32>(v802);
              p16 = v803;
              break;
            }
            let v804 = (v797 == 0u);
            if v804 {
              let v805 = (v798 == 0u);
              if v805 {
                let v806 = bitcast<f32>(v795);
                p16 = v806;
                break;
              }
              let v807 = f32(v798);
              let v808 = v807 * 5.9604645E-8f;
              let v809 = bitcast<u32>(v808);
              let v810 = v809 | v795;
              let v811 = bitcast<f32>(v810);
              p16 = v811;
              break;
            }
            let v812 = v797 + 112u;
            let v813 = v812 << 23u;
            let v814 = v795 | v813;
            let v815 = v798 << 13u;
            let v816 = v814 | v815;
            let v817 = bitcast<f32>(v816);
            p16 = v817;
            break;
          }
          p17 = p16;
          break;
        }
        let v818 = (v279 == 2u);
        if v818 {
          let v819 = p15 << 16u;
          let v820 = bitcast<f32>(v819);
          p17 = v820;
          break;
        }
        let v821 = bitcast<f32>(p15);
        p17 = v821;
        break;
      }
      let v822 = (v121 != 0u);
      if v822 {
        p18 = p17;
      } else {
        let v823 = p17 - p4;
        p18 = v823;
      }
      let v824 = p18 * v275;
      let v825 = np[1][2];
      let v826 = (v825 != 0u);
      if v826 {
        let v827 = np[2][0];
        let v828 = v827 + p11;
        loop {
          if v280 {
            p19 = v280;
          } else {
            let v829 = (v279 == 2u);
            p19 = v829;
          }
          if p19 {
            p21 = 2u;
            break;
          }
          let v830 = (v279 == 6u);
          if v830 {
            p20 = v830;
          } else {
            let v831 = (v279 == 7u);
            p20 = v831;
          }
          if p20 {
            p21 = 1u;
            break;
          }
          let v832 = (v279 == 5u);
          if v832 {
            p21 = 8u;
            break;
          }
          p21 = 4u;
          break;
        }
        loop {
          let v833 = (p21 == 4u);
          if v833 {
            let v834 = v828 * 4u;
            let v835 = v834 >> 2u;
            let v836 = NS[(v835 * 4u) >> 2u];
            p22 = v836;
            break;
          }
          let v837 = (p21 == 2u);
          if v837 {
            let v838 = v828 >> 1u;
            let v839 = v838 * 4u;
            let v840 = v839 >> 2u;
            let v841 = NS[(v840 * 4u) >> 2u];
            let v842 = v828 & 1u;
            let v843 = v842 * 16u;
            let v844 = v843 & 31u;
            let v845 = v841 >> v844;
            let v846 = v845 & 65535u;
            p22 = v846;
            break;
          }
          let v847 = v828 >> 2u;
          let v848 = v847 * 4u;
          let v849 = v848 >> 2u;
          let v850 = NS[(v849 * 4u) >> 2u];
          let v851 = v828 & 3u;
          let v852 = v851 * 8u;
          let v853 = v852 & 31u;
          let v854 = v850 >> v853;
          let v855 = v854 & 255u;
          p22 = v855;
          break;
        }
        loop {
          if v280 {
            loop {
              let v856 = p22 & 32768u;
              let v857 = v856 << 16u;
              let v858 = p22 >> 10u;
              let v859 = v858 & 31u;
              let v860 = p22 & 1023u;
              let v861 = (v859 == 31u);
              if v861 {
                let v862 = v857 | 2139095040u;
                let v863 = v860 << 13u;
                let v864 = v862 | v863;
                let v865 = bitcast<f32>(v864);
                p23 = v865;
                break;
              }
              let v866 = (v859 == 0u);
              if v866 {
                let v867 = (v860 == 0u);
                if v867 {
                  let v868 = bitcast<f32>(v857);
                  p23 = v868;
                  break;
                }
                let v869 = f32(v860);
                let v870 = v869 * 5.9604645E-8f;
                let v871 = bitcast<u32>(v870);
                let v872 = v871 | v857;
                let v873 = bitcast<f32>(v872);
                p23 = v873;
                break;
              }
              let v874 = v859 + 112u;
              let v875 = v874 << 23u;
              let v876 = v857 | v875;
              let v877 = v860 << 13u;
              let v878 = v876 | v877;
              let v879 = bitcast<f32>(v878);
              p23 = v879;
              break;
            }
            p24 = p23;
            break;
          }
          let v880 = (v279 == 2u);
          if v880 {
            let v881 = p22 << 16u;
            let v882 = bitcast<f32>(v881);
            p24 = v882;
            break;
          }
          let v883 = bitcast<f32>(p22);
          p24 = v883;
          break;
        }
        let v884 = v824 * p24;
        p25 = v884;
      } else {
        p25 = v824;
      }
      let v885 = np[1][3];
      let v886 = (v885 != 0u);
      if v886 {
        p26 = v122;
      } else {
        p26 = v886;
      }
      if p26 {
        let v887 = np[2][1];
        let v888 = v887 + p11;
        loop {
          if v280 {
            p27 = v280;
          } else {
            let v889 = (v279 == 2u);
            p27 = v889;
          }
          if p27 {
            p29 = 2u;
            break;
          }
          let v890 = (v279 == 6u);
          if v890 {
            p28 = v890;
          } else {
            let v891 = (v279 == 7u);
            p28 = v891;
          }
          if p28 {
            p29 = 1u;
            break;
          }
          let v892 = (v279 == 5u);
          if v892 {
            p29 = 8u;
            break;
          }
          p29 = 4u;
          break;
        }
        loop {
          let v893 = (p29 == 4u);
          if v893 {
            let v894 = v888 * 4u;
            let v895 = v894 >> 2u;
            let v896 = NB[(v895 * 4u) >> 2u];
            p30 = v896;
            break;
          }
          let v897 = (p29 == 2u);
          if v897 {
            let v898 = v888 >> 1u;
            let v899 = v898 * 4u;
            let v900 = v899 >> 2u;
            let v901 = NB[(v900 * 4u) >> 2u];
            let v902 = v888 & 1u;
            let v903 = v902 * 16u;
            let v904 = v903 & 31u;
            let v905 = v901 >> v904;
            let v906 = v905 & 65535u;
            p30 = v906;
            break;
          }
          let v907 = v888 >> 2u;
          let v908 = v907 * 4u;
          let v909 = v908 >> 2u;
          let v910 = NB[(v909 * 4u) >> 2u];
          let v911 = v888 & 3u;
          let v912 = v911 * 8u;
          let v913 = v912 & 31u;
          let v914 = v910 >> v913;
          let v915 = v914 & 255u;
          p30 = v915;
          break;
        }
        loop {
          if v280 {
            loop {
              let v916 = p30 & 32768u;
              let v917 = v916 << 16u;
              let v918 = p30 >> 10u;
              let v919 = v918 & 31u;
              let v920 = p30 & 1023u;
              let v921 = (v919 == 31u);
              if v921 {
                let v922 = v917 | 2139095040u;
                let v923 = v920 << 13u;
                let v924 = v922 | v923;
                let v925 = bitcast<f32>(v924);
                p31 = v925;
                break;
              }
              let v926 = (v919 == 0u);
              if v926 {
                let v927 = (v920 == 0u);
                if v927 {
                  let v928 = bitcast<f32>(v917);
                  p31 = v928;
                  break;
                }
                let v929 = f32(v920);
                let v930 = v929 * 5.9604645E-8f;
                let v931 = bitcast<u32>(v930);
                let v932 = v931 | v917;
                let v933 = bitcast<f32>(v932);
                p31 = v933;
                break;
              }
              let v934 = v919 + 112u;
              let v935 = v934 << 23u;
              let v936 = v917 | v935;
              let v937 = v920 << 13u;
              let v938 = v936 | v937;
              let v939 = bitcast<f32>(v938);
              p31 = v939;
              break;
            }
            p32 = p31;
            break;
          }
          let v940 = (v279 == 2u);
          if v940 {
            let v941 = p30 << 16u;
            let v942 = bitcast<f32>(v941);
            p32 = v942;
            break;
          }
          let v943 = bitcast<f32>(p30);
          p32 = v943;
          break;
        }
        let v944 = p25 + p32;
        p33 = v944;
      } else {
        p33 = p25;
      }
      let v945 = bitcast<u32>(p33);
      NO[(v763 * 4u) >> 2u] = v945;
      continuing {
        let v946 = p11 + 256u;
        p11 = v946;
      }
    }
    break;
  }
  return;
}
