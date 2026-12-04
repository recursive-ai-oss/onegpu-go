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
  var v146: bool;
  var v220: bool;
  let v91 = a_GemmTile_gid;
  let v92 = a_GemmTile_tid;
  let v93 = v91[1];
  let v94 = gp[5][3];
  let v95 = v93 * v94;
  let v96 = v91[0];
  let v97 = v95 + v96;
  let v98 = gp[6][0];
  let v99 = gp[6][1];
  let v100 = v98 * v99;
  let v101 = v97 / v100;
  let v102 = v97 % v100;
  let v103 = v102 / v99;
  let v104 = v102 % v99;
  let v105 = v92[0];
  let v106 = v105 % 16u;
  let v107 = v105 / 16u;
  let v108 = gp[1][1];
  let v109 = v108 & 1u;
  let v110 = (v109 != 0u);
  let v111 = v108 & 2u;
  let v112 = (v111 != 0u);
  let v113 = gp[2][3];
  let v114 = gp[3][2];
  let v115 = v101 * v114;
  let v116 = v113 + v115;
  let v117 = gp[3][0];
  let v118 = gp[3][3];
  let v119 = v101 * v118;
  let v120 = v117 + v119;
  let v121 = gp[3][1];
  let v122 = gp[4][0];
  let v123 = v101 * v122;
  let v124 = v121 + v123;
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
    let v125 = gp[0][3];
    let v126 = (p18 < v125);
    if !(v126) {
      break;
    }
    p56 = 0u;
    loop {
      let v127 = (p56 < 4u);
      if !(v127) {
        break;
      }
      let v128 = p56 * 256u;
      let v129 = v105 + v128;
      let v130 = v129 / 16u;
      let v131 = v129 % 16u;
      let v132 = v103 * 64u;
      let v133 = v132 + v130;
      let v134 = p18 + v131;
      let v135 = gp[0][1];
      let v136 = (v133 < v135);
      if v136 {
        let v137 = (v134 < v125);
        p74 = v137;
      } else {
        p74 = v136;
      }
      if p74 {
        let v138 = gp[0][0];
        if v110 {
          let v139 = gp[2][0];
          let v140 = v134 * v139;
          let v141 = v140 + v133;
          p75 = v141;
        } else {
          let v142 = gp[2][0];
          let v143 = v133 * v142;
          let v144 = v143 + v134;
          p75 = v144;
        }
        let v145 = v116 + p75;
        loop {
          v146 = (v138 == 1u);
          if v146 {
            p76 = v146;
          } else {
            let v147 = (v138 == 2u);
            p76 = v147;
          }
          if p76 {
            p78 = 2u;
            break;
          }
          let v148 = (v138 == 6u);
          if v148 {
            p77 = v148;
          } else {
            let v149 = (v138 == 7u);
            p77 = v149;
          }
          if p77 {
            p78 = 1u;
            break;
          }
          let v150 = (v138 == 5u);
          if v150 {
            p78 = 8u;
            break;
          }
          p78 = 4u;
          break;
        }
        loop {
          let v151 = (p78 == 4u);
          if v151 {
            let v152 = v145 * 4u;
            let v153 = v152 >> 2u;
            let v154 = GA[(v153 * 4u) >> 2u];
            p79 = v154;
            break;
          }
          let v155 = (p78 == 2u);
          if v155 {
            let v156 = v145 >> 1u;
            let v157 = v156 * 4u;
            let v158 = v157 >> 2u;
            let v159 = GA[(v158 * 4u) >> 2u];
            let v160 = v145 & 1u;
            let v161 = v160 * 16u;
            let v162 = v161 & 31u;
            let v163 = v159 >> v162;
            let v164 = v163 & 65535u;
            p79 = v164;
            break;
          }
          let v165 = v145 >> 2u;
          let v166 = v165 * 4u;
          let v167 = v166 >> 2u;
          let v168 = GA[(v167 * 4u) >> 2u];
          let v169 = v145 & 3u;
          let v170 = v169 * 8u;
          let v171 = v170 & 31u;
          let v172 = v168 >> v171;
          let v173 = v172 & 255u;
          p79 = v173;
          break;
        }
        loop {
          if v146 {
            loop {
              let v174 = p79 & 32768u;
              let v175 = v174 << 16u;
              let v176 = p79 >> 10u;
              let v177 = v176 & 31u;
              let v178 = p79 & 1023u;
              let v179 = (v177 == 31u);
              if v179 {
                let v180 = v175 | 2139095040u;
                let v181 = v178 << 13u;
                let v182 = v180 | v181;
                let v183 = bitcast<f32>(v182);
                p80 = v183;
                break;
              }
              let v184 = (v177 == 0u);
              if v184 {
                let v185 = (v178 == 0u);
                if v185 {
                  let v186 = bitcast<f32>(v175);
                  p80 = v186;
                  break;
                }
                let v187 = f32(v178);
                let v188 = v187 * 5.9604645E-8f;
                let v189 = bitcast<u32>(v188);
                let v190 = v189 | v175;
                let v191 = bitcast<f32>(v190);
                p80 = v191;
                break;
              }
              let v192 = v177 + 112u;
              let v193 = v192 << 23u;
              let v194 = v175 | v193;
              let v195 = v178 << 13u;
              let v196 = v194 | v195;
              let v197 = bitcast<f32>(v196);
              p80 = v197;
              break;
            }
            p81 = p80;
            break;
          }
          let v198 = (v138 == 2u);
          if v198 {
            let v199 = p79 << 16u;
            let v200 = bitcast<f32>(v199);
            p81 = v200;
            break;
          }
          let v201 = bitcast<f32>(p79);
          p81 = v201;
          break;
        }
        p82 = p81;
      } else {
        p82 = 0.0f;
      }
      let v202 = v130 * 16u;
      let v203 = v202 + v131;
      As[v203] = p82;
      let v204 = v129 / 64u;
      let v205 = v129 % 64u;
      let v206 = p18 + v204;
      let v207 = v104 * 64u;
      let v208 = v207 + v205;
      let v209 = (v206 < v125);
      if v209 {
        let v210 = gp[0][2];
        let v211 = (v208 < v210);
        p83 = v211;
      } else {
        p83 = v209;
      }
      if p83 {
        let v212 = gp[0][0];
        if v112 {
          let v213 = gp[2][1];
          let v214 = v208 * v213;
          let v215 = v214 + v206;
          p84 = v215;
        } else {
          let v216 = gp[2][1];
          let v217 = v206 * v216;
          let v218 = v217 + v208;
          p84 = v218;
        }
        let v219 = v120 + p84;
        loop {
          v220 = (v212 == 1u);
          if v220 {
            p85 = v220;
          } else {
            let v221 = (v212 == 2u);
            p85 = v221;
          }
          if p85 {
            p87 = 2u;
            break;
          }
          let v222 = (v212 == 6u);
          if v222 {
            p86 = v222;
          } else {
            let v223 = (v212 == 7u);
            p86 = v223;
          }
          if p86 {
            p87 = 1u;
            break;
          }
          let v224 = (v212 == 5u);
          if v224 {
            p87 = 8u;
            break;
          }
          p87 = 4u;
          break;
        }
        loop {
          let v225 = (p87 == 4u);
          if v225 {
            let v226 = v219 * 4u;
            let v227 = v226 >> 2u;
            let v228 = GB[(v227 * 4u) >> 2u];
            p88 = v228;
            break;
          }
          let v229 = (p87 == 2u);
          if v229 {
            let v230 = v219 >> 1u;
            let v231 = v230 * 4u;
            let v232 = v231 >> 2u;
            let v233 = GB[(v232 * 4u) >> 2u];
            let v234 = v219 & 1u;
            let v235 = v234 * 16u;
            let v236 = v235 & 31u;
            let v237 = v233 >> v236;
            let v238 = v237 & 65535u;
            p88 = v238;
            break;
          }
          let v239 = v219 >> 2u;
          let v240 = v239 * 4u;
          let v241 = v240 >> 2u;
          let v242 = GB[(v241 * 4u) >> 2u];
          let v243 = v219 & 3u;
          let v244 = v243 * 8u;
          let v245 = v244 & 31u;
          let v246 = v242 >> v245;
          let v247 = v246 & 255u;
          p88 = v247;
          break;
        }
        loop {
          if v220 {
            loop {
              let v248 = p88 & 32768u;
              let v249 = v248 << 16u;
              let v250 = p88 >> 10u;
              let v251 = v250 & 31u;
              let v252 = p88 & 1023u;
              let v253 = (v251 == 31u);
              if v253 {
                let v254 = v249 | 2139095040u;
                let v255 = v252 << 13u;
                let v256 = v254 | v255;
                let v257 = bitcast<f32>(v256);
                p89 = v257;
                break;
              }
              let v258 = (v251 == 0u);
              if v258 {
                let v259 = (v252 == 0u);
                if v259 {
                  let v260 = bitcast<f32>(v249);
                  p89 = v260;
                  break;
                }
                let v261 = f32(v252);
                let v262 = v261 * 5.9604645E-8f;
                let v263 = bitcast<u32>(v262);
                let v264 = v263 | v249;
                let v265 = bitcast<f32>(v264);
                p89 = v265;
                break;
              }
              let v266 = v251 + 112u;
              let v267 = v266 << 23u;
              let v268 = v249 | v267;
              let v269 = v252 << 13u;
              let v270 = v268 | v269;
              let v271 = bitcast<f32>(v270);
              p89 = v271;
              break;
            }
            p90 = p89;
            break;
          }
          let v272 = (v212 == 2u);
          if v272 {
            let v273 = p88 << 16u;
            let v274 = bitcast<f32>(v273);
            p90 = v274;
            break;
          }
          let v275 = bitcast<f32>(p88);
          p90 = v275;
          break;
        }
        p91 = p90;
      } else {
        p91 = 0.0f;
      }
      let v276 = v204 * 64u;
      let v277 = v276 + v205;
      Bs[v277] = p91;
      continuing {
        let v278 = p56 + 1u;
        p56 = v278;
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
      let v279 = (p73 < 16u);
      if !(v279) {
        break;
      }
      let v280 = v107 * 16u;
      let v281 = v280 + p73;
      let v282 = As[v281];
      let v283 = v107 + 16u;
      let v284 = v283 * 16u;
      let v285 = v284 + p73;
      let v286 = As[v285];
      let v287 = v107 + 32u;
      let v288 = v287 * 16u;
      let v289 = v288 + p73;
      let v290 = As[v289];
      let v291 = v107 + 48u;
      let v292 = v291 * 16u;
      let v293 = v292 + p73;
      let v294 = As[v293];
      let v295 = p73 * 64u;
      let v296 = v295 + v106;
      let v297 = Bs[v296];
      let v298 = v296 + 16u;
      let v299 = Bs[v298];
      let v300 = v296 + 32u;
      let v301 = Bs[v300];
      let v302 = v296 + 48u;
      let v303 = Bs[v302];
      let v304 = v282 * v297;
      let v305 = p57 + v304;
      let v306 = v282 * v299;
      let v307 = p58 + v306;
      let v308 = v282 * v301;
      let v309 = p59 + v308;
      let v310 = v282 * v303;
      let v311 = p60 + v310;
      let v312 = v286 * v297;
      let v313 = p61 + v312;
      let v314 = v286 * v299;
      let v315 = p62 + v314;
      let v316 = v286 * v301;
      let v317 = p63 + v316;
      let v318 = v286 * v303;
      let v319 = p64 + v318;
      let v320 = v290 * v297;
      let v321 = p65 + v320;
      let v322 = v290 * v299;
      let v323 = p66 + v322;
      let v324 = v290 * v301;
      let v325 = p67 + v324;
      let v326 = v290 * v303;
      let v327 = p68 + v326;
      let v328 = v294 * v297;
      let v329 = p69 + v328;
      let v330 = v294 * v299;
      let v331 = p70 + v330;
      let v332 = v294 * v301;
      let v333 = p71 + v332;
      let v334 = v294 * v303;
      let v335 = p72 + v334;
      continuing {
        let v336 = p73 + 1u;
        p57 = v305;
        p58 = v307;
        p59 = v309;
        p60 = v311;
        p61 = v313;
        p62 = v315;
        p63 = v317;
        p64 = v319;
        p65 = v321;
        p66 = v323;
        p67 = v325;
        p68 = v327;
        p69 = v329;
        p70 = v331;
        p71 = v333;
        p72 = v335;
        p73 = v336;
      }
    }
    workgroupBarrier();
    continuing {
      let v337 = p18 + 16u;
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
      p18 = v337;
    }
  }
  let v338 = array<f32, 16>(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17);
  l0_acc = v338;
  p19 = f32();
  p20 = 0u;
  loop {
    let v339 = (p20 < 4u);
    if !(v339) {
      break;
    }
    p21 = p19;
    p22 = 0u;
    loop {
      let v340 = (p22 < 4u);
      if !(v340) {
        break;
      }
      let v341 = v103 * 64u;
      let v342 = v341 + v107;
      let v343 = 16u * p20;
      let v344 = v342 + v343;
      let v345 = v104 * 64u;
      let v346 = v345 + v106;
      let v347 = 16u * p22;
      let v348 = v346 + v347;
      let v349 = gp[0][1];
      let v350 = (v344 < v349);
      if v350 {
        let v351 = gp[0][2];
        let v352 = (v348 < v351);
        p23 = v352;
      } else {
        p23 = v350;
      }
      if p23 {
        let v353 = gp[2][2];
        let v354 = v344 * v353;
        let v355 = v124 + v354;
        let v356 = v355 + v348;
        let v357 = bitcast<f32>(gp[1][2]);
        let v358 = p20 * 4u;
        let v359 = v358 + p22;
        let v360 = l0_acc[v359];
        let v361 = v357 * v360;
        let v362 = bitcast<f32>(gp[1][3]);
        let v363 = (v362 != 0.0f);
        if v363 {
          let v364 = v356 * 4u;
          let v365 = v364 >> 2u;
          let v366 = GC[(v365 * 4u) >> 2u];
          let v367 = bitcast<f32>(v366);
          let v368 = v362 * v367;
          let v369 = v361 + v368;
          p24 = v369;
        } else {
          p24 = v361;
        }
        let v370 = gp[4][1];
        let v371 = (v370 != 0u);
        if v371 {
          let v372 = gp[4][2];
          let v373 = gp[4][3];
          let v374 = (v373 != 0u);
          if v374 {
            p25 = v344;
          } else {
            p25 = v348;
          }
          let v375 = v372 + p25;
          let v376 = v375 * 4u;
          let v377 = v376 >> 2u;
          let v378 = GBias[(v377 * 4u) >> 2u];
          let v379 = bitcast<f32>(v378);
          let v380 = p24 + v379;
          p26 = v380;
        } else {
          p26 = p24;
        }
        let v381 = gp[5][0];
        let v382 = (v381 != 255u);
        if v382 {
          let v383 = bitcast<f32>(gp[5][1]);
          let v384 = bitcast<f32>(gp[5][2]);
          loop {
            switch v381 {
              case 1u: {
                let v385 = bitcast<u32>(p26);
                let v386 = v385 ^ 2147483648u;
                let v387 = bitcast<f32>(v386);
                p50 = v387;
                p51 = true;
              }
              case 2u: {
                let v388 = bitcast<u32>(p26);
                let v389 = v388 & 2147483647u;
                let v390 = bitcast<f32>(v389);
                p50 = v390;
                p51 = true;
              }
              case 3u: {
                let v391 = sqrt(p26);
                p50 = v391;
                p51 = true;
              }
              case 4u: {
                let v392 = 1.0f / p26;
                p50 = v392;
                p51 = true;
              }
              case 5u: {
                let v393 = exp(p26);
                p50 = v393;
                p51 = true;
              }
              case 6u: {
                let v394 = log(p26);
                p50 = v394;
                p51 = true;
              }
              case 7u: {
                let v395 = abs(p26);
                let v396 = min(v395, 20.0f);
                let v397 = -2.0f * v396;
                let v398 = exp(v397);
                let v399 = 1.0f - v398;
                let v400 = 1.0f + v398;
                let v401 = v399 / v400;
                let v402 = (p26 < 0.0f);
                if v402 {
                  let v403 = -v401;
                  p49 = v403;
                } else {
                  let v404 = bitcast<u32>(p26);
                  let v405 = v404 & 2139095040u;
                  let v406 = (v405 == 2139095040u);
                  if v406 {
                    let v407 = v404 & 8388607u;
                    let v408 = (v407 != 0u);
                    p47 = v408;
                  } else {
                    p47 = v406;
                  }
                  if p47 {
                    p48 = p26;
                  } else {
                    p48 = v401;
                  }
                  p49 = p48;
                }
                p50 = p49;
                p51 = true;
              }
              case 8u: {
                loop {
                  let v409 = abs(p26);
                  let v410 = (v409 >= 3.9f);
                  if v410 {
                    let v411 = (p26 < 0.0f);
                    if v411 {
                      p45 = -1.0f;
                    } else {
                      p45 = 1.0f;
                    }
                    p46 = p45;
                    break;
                  }
                  let v412 = v409 * v409;
                  p40 = v409;
                  p41 = v409;
                  p42 = 0u;
                  loop {
                    let v413 = (p42 < 80u);
                    if !(v413) {
                      p43 = p41;
                      break;
                    }
                    let v414 = 2.0f * v412;
                    let v415 = p40 * v414;
                    let v416 = 2u * p42;
                    let v417 = v416 + 3u;
                    let v418 = f32(v417);
                    let v419 = v415 / v418;
                    let v420 = p41 + v419;
                    let v421 = v420 * 1E-8f;
                    let v422 = (v419 < v421);
                    if v422 {
                      p43 = v420;
                      break;
                    }
                    continuing {
                      let v423 = p42 + 1u;
                      p40 = v419;
                      p41 = v420;
                      p42 = v423;
                    }
                  }
                  let v424 = -v412;
                  let v425 = exp(v424);
                  let v426 = 1.1283792f * v425;
                  let v427 = v426 * p43;
                  let v428 = (p26 < 0.0f);
                  if v428 {
                    let v429 = -v427;
                    p44 = v429;
                  } else {
                    p44 = v427;
                  }
                  p46 = p44;
                  break;
                }
                p50 = p46;
                p51 = true;
              }
              case 9u: {
                let v430 = -p26;
                let v431 = exp(v430);
                let v432 = 1.0f + v431;
                let v433 = 1.0f / v432;
                p50 = v433;
                p51 = true;
              }
              case 10u: {
                let v434 = bitcast<u32>(p26);
                let v435 = v434 & 2139095040u;
                let v436 = (v435 == 2139095040u);
                if v436 {
                  let v437 = v434 & 8388607u;
                  let v438 = (v437 != 0u);
                  p38 = v438;
                } else {
                  p38 = v436;
                }
                if p38 {
                  p39 = p26;
                } else {
                  let v439 = max(p26, 0.0f);
                  p39 = v439;
                }
                p50 = p39;
                p51 = true;
              }
              case 11u: {
                let v440 = p26 * 0.70710677f;
                loop {
                  let v441 = abs(v440);
                  let v442 = (v441 >= 3.9f);
                  if v442 {
                    let v443 = (v440 < 0.0f);
                    if v443 {
                      p36 = -1.0f;
                    } else {
                      p36 = 1.0f;
                    }
                    p37 = p36;
                    break;
                  }
                  let v444 = v441 * v441;
                  p31 = v441;
                  p32 = v441;
                  p33 = 0u;
                  loop {
                    let v445 = (p33 < 80u);
                    if !(v445) {
                      p34 = p32;
                      break;
                    }
                    let v446 = 2.0f * v444;
                    let v447 = p31 * v446;
                    let v448 = 2u * p33;
                    let v449 = v448 + 3u;
                    let v450 = f32(v449);
                    let v451 = v447 / v450;
                    let v452 = p32 + v451;
                    let v453 = v452 * 1E-8f;
                    let v454 = (v451 < v453);
                    if v454 {
                      p34 = v452;
                      break;
                    }
                    continuing {
                      let v455 = p33 + 1u;
                      p31 = v451;
                      p32 = v452;
                      p33 = v455;
                    }
                  }
                  let v456 = -v444;
                  let v457 = exp(v456);
                  let v458 = 1.1283792f * v457;
                  let v459 = v458 * p34;
                  let v460 = (v440 < 0.0f);
                  if v460 {
                    let v461 = -v459;
                    p35 = v461;
                  } else {
                    p35 = v459;
                  }
                  p37 = p35;
                  break;
                }
                let v462 = 1.0f + p37;
                let v463 = p26 * 0.5f;
                let v464 = v463 * v462;
                p50 = v464;
                p51 = true;
              }
              case 12u: {
                let v465 = p26 * p26;
                let v466 = v465 * p26;
                let v467 = 0.044715f * v466;
                let v468 = p26 + v467;
                let v469 = 0.7978846f * v468;
                let v470 = abs(v469);
                let v471 = min(v470, 20.0f);
                let v472 = -2.0f * v471;
                let v473 = exp(v472);
                let v474 = 1.0f - v473;
                let v475 = 1.0f + v473;
                let v476 = v474 / v475;
                let v477 = (v469 < 0.0f);
                if v477 {
                  let v478 = -v476;
                  p30 = v478;
                } else {
                  let v479 = bitcast<u32>(v469);
                  let v480 = v479 & 2139095040u;
                  let v481 = (v480 == 2139095040u);
                  if v481 {
                    let v482 = v479 & 8388607u;
                    let v483 = (v482 != 0u);
                    p28 = v483;
                  } else {
                    p28 = v481;
                  }
                  if p28 {
                    p29 = v469;
                  } else {
                    p29 = v476;
                  }
                  p30 = p29;
                }
                let v484 = 1.0f + p30;
                let v485 = 0.5f * p26;
                let v486 = v485 * v484;
                p50 = v486;
                p51 = true;
              }
              case 13u: {
                let v487 = -p26;
                let v488 = exp(v487);
                let v489 = 1.0f + v488;
                let v490 = p26 / v489;
                p50 = v490;
                p51 = true;
              }
              case 14u: {
                let v491 = v383 * p26;
                let v492 = v491 + v384;
                let v493 = min(1.0f, v492);
                let v494 = max(0.0f, v493);
                p50 = v494;
                p51 = true;
              }
              case 15u: {
                let v495 = p26 / 6.0f;
                let v496 = v495 + 0.5f;
                let v497 = min(1.0f, v496);
                let v498 = max(0.0f, v497);
                let v499 = p26 * v498;
                p50 = v499;
                p51 = true;
              }
              case 16u: {
                let v500 = max(p26, v383);
                let v501 = min(v500, v384);
                p50 = v501;
                p51 = true;
              }
              case 17u: {
                let v502 = (p26 >= 0.0f);
                if v502 {
                  p27 = p26;
                } else {
                  let v503 = v383 * p26;
                  p27 = v503;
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
        let v504 = v356 * 4u;
        let v505 = v504 >> 2u;
        let v506 = bitcast<u32>(p54);
        GC[(v505 * 4u) >> 2u] = v506;
        p55 = p53;
      } else {
        p55 = p21;
      }
      continuing {
        let v507 = p22 + 1u;
        p21 = p55;
        p22 = v507;
      }
    }
    continuing {
      let v508 = p20 + 1u;
      p19 = p21;
      p20 = v508;
    }
  }
  return;
}
