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
  var v148: bool;
  var v222: bool;
  let v91 = a_GemmTile_gid;
  let v92 = a_GemmTile_tid;
  loop {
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
    let v105 = gp[1][0];
    let v106 = (v101 >= v105);
    if v106 {
      break;
    }
    let v107 = v92[0];
    let v108 = v107 % 16u;
    let v109 = v107 / 16u;
    let v110 = gp[1][1];
    let v111 = v110 & 1u;
    let v112 = (v111 != 0u);
    let v113 = v110 & 2u;
    let v114 = (v113 != 0u);
    let v115 = gp[2][3];
    let v116 = gp[3][2];
    let v117 = v101 * v116;
    let v118 = v115 + v117;
    let v119 = gp[3][0];
    let v120 = gp[3][3];
    let v121 = v101 * v120;
    let v122 = v119 + v121;
    let v123 = gp[3][1];
    let v124 = gp[4][0];
    let v125 = v101 * v124;
    let v126 = v123 + v125;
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
      let v127 = gp[0][3];
      let v128 = (p18 < v127);
      if !(v128) {
        break;
      }
      p56 = 0u;
      loop {
        let v129 = (p56 < 4u);
        if !(v129) {
          break;
        }
        let v130 = p56 * 256u;
        let v131 = v107 + v130;
        let v132 = v131 / 16u;
        let v133 = v131 % 16u;
        let v134 = v103 * 64u;
        let v135 = v134 + v132;
        let v136 = p18 + v133;
        let v137 = gp[0][1];
        let v138 = (v135 < v137);
        if v138 {
          let v139 = (v136 < v127);
          p74 = v139;
        } else {
          p74 = v138;
        }
        if p74 {
          let v140 = gp[0][0];
          if v112 {
            let v141 = gp[2][0];
            let v142 = v136 * v141;
            let v143 = v142 + v135;
            p75 = v143;
          } else {
            let v144 = gp[2][0];
            let v145 = v135 * v144;
            let v146 = v145 + v136;
            p75 = v146;
          }
          let v147 = v118 + p75;
          loop {
            v148 = (v140 == 1u);
            if v148 {
              p76 = v148;
            } else {
              let v149 = (v140 == 2u);
              p76 = v149;
            }
            if p76 {
              p78 = 2u;
              break;
            }
            let v150 = (v140 == 6u);
            if v150 {
              p77 = v150;
            } else {
              let v151 = (v140 == 7u);
              p77 = v151;
            }
            if p77 {
              p78 = 1u;
              break;
            }
            let v152 = (v140 == 5u);
            if v152 {
              p78 = 8u;
              break;
            }
            p78 = 4u;
            break;
          }
          loop {
            let v153 = (p78 == 4u);
            if v153 {
              let v154 = v147 * 4u;
              let v155 = v154 >> 2u;
              let v156 = GA[(v155 * 4u) >> 2u];
              p79 = v156;
              break;
            }
            let v157 = (p78 == 2u);
            if v157 {
              let v158 = v147 >> 1u;
              let v159 = v158 * 4u;
              let v160 = v159 >> 2u;
              let v161 = GA[(v160 * 4u) >> 2u];
              let v162 = v147 & 1u;
              let v163 = v162 * 16u;
              let v164 = v163 & 31u;
              let v165 = v161 >> v164;
              let v166 = v165 & 65535u;
              p79 = v166;
              break;
            }
            let v167 = v147 >> 2u;
            let v168 = v167 * 4u;
            let v169 = v168 >> 2u;
            let v170 = GA[(v169 * 4u) >> 2u];
            let v171 = v147 & 3u;
            let v172 = v171 * 8u;
            let v173 = v172 & 31u;
            let v174 = v170 >> v173;
            let v175 = v174 & 255u;
            p79 = v175;
            break;
          }
          loop {
            if v148 {
              loop {
                let v176 = p79 & 32768u;
                let v177 = v176 << 16u;
                let v178 = p79 >> 10u;
                let v179 = v178 & 31u;
                let v180 = p79 & 1023u;
                let v181 = (v179 == 31u);
                if v181 {
                  let v182 = v177 | 2139095040u;
                  let v183 = v180 << 13u;
                  let v184 = v182 | v183;
                  let v185 = bitcast<f32>(v184);
                  p80 = v185;
                  break;
                }
                let v186 = (v179 == 0u);
                if v186 {
                  let v187 = (v180 == 0u);
                  if v187 {
                    let v188 = bitcast<f32>(v177);
                    p80 = v188;
                    break;
                  }
                  let v189 = f32(v180);
                  let v190 = v189 * 5.9604645E-8f;
                  let v191 = bitcast<u32>(v190);
                  let v192 = v191 | v177;
                  let v193 = bitcast<f32>(v192);
                  p80 = v193;
                  break;
                }
                let v194 = v179 + 112u;
                let v195 = v194 << 23u;
                let v196 = v177 | v195;
                let v197 = v180 << 13u;
                let v198 = v196 | v197;
                let v199 = bitcast<f32>(v198);
                p80 = v199;
                break;
              }
              p81 = p80;
              break;
            }
            let v200 = (v140 == 2u);
            if v200 {
              let v201 = p79 << 16u;
              let v202 = bitcast<f32>(v201);
              p81 = v202;
              break;
            }
            let v203 = bitcast<f32>(p79);
            p81 = v203;
            break;
          }
          p82 = p81;
        } else {
          p82 = 0.0f;
        }
        let v204 = v132 * 16u;
        let v205 = v204 + v133;
        As[v205] = p82;
        let v206 = v131 / 64u;
        let v207 = v131 % 64u;
        let v208 = p18 + v206;
        let v209 = v104 * 64u;
        let v210 = v209 + v207;
        let v211 = (v208 < v127);
        if v211 {
          let v212 = gp[0][2];
          let v213 = (v210 < v212);
          p83 = v213;
        } else {
          p83 = v211;
        }
        if p83 {
          let v214 = gp[0][0];
          if v114 {
            let v215 = gp[2][1];
            let v216 = v210 * v215;
            let v217 = v216 + v208;
            p84 = v217;
          } else {
            let v218 = gp[2][1];
            let v219 = v208 * v218;
            let v220 = v219 + v210;
            p84 = v220;
          }
          let v221 = v122 + p84;
          loop {
            v222 = (v214 == 1u);
            if v222 {
              p85 = v222;
            } else {
              let v223 = (v214 == 2u);
              p85 = v223;
            }
            if p85 {
              p87 = 2u;
              break;
            }
            let v224 = (v214 == 6u);
            if v224 {
              p86 = v224;
            } else {
              let v225 = (v214 == 7u);
              p86 = v225;
            }
            if p86 {
              p87 = 1u;
              break;
            }
            let v226 = (v214 == 5u);
            if v226 {
              p87 = 8u;
              break;
            }
            p87 = 4u;
            break;
          }
          loop {
            let v227 = (p87 == 4u);
            if v227 {
              let v228 = v221 * 4u;
              let v229 = v228 >> 2u;
              let v230 = GB[(v229 * 4u) >> 2u];
              p88 = v230;
              break;
            }
            let v231 = (p87 == 2u);
            if v231 {
              let v232 = v221 >> 1u;
              let v233 = v232 * 4u;
              let v234 = v233 >> 2u;
              let v235 = GB[(v234 * 4u) >> 2u];
              let v236 = v221 & 1u;
              let v237 = v236 * 16u;
              let v238 = v237 & 31u;
              let v239 = v235 >> v238;
              let v240 = v239 & 65535u;
              p88 = v240;
              break;
            }
            let v241 = v221 >> 2u;
            let v242 = v241 * 4u;
            let v243 = v242 >> 2u;
            let v244 = GB[(v243 * 4u) >> 2u];
            let v245 = v221 & 3u;
            let v246 = v245 * 8u;
            let v247 = v246 & 31u;
            let v248 = v244 >> v247;
            let v249 = v248 & 255u;
            p88 = v249;
            break;
          }
          loop {
            if v222 {
              loop {
                let v250 = p88 & 32768u;
                let v251 = v250 << 16u;
                let v252 = p88 >> 10u;
                let v253 = v252 & 31u;
                let v254 = p88 & 1023u;
                let v255 = (v253 == 31u);
                if v255 {
                  let v256 = v251 | 2139095040u;
                  let v257 = v254 << 13u;
                  let v258 = v256 | v257;
                  let v259 = bitcast<f32>(v258);
                  p89 = v259;
                  break;
                }
                let v260 = (v253 == 0u);
                if v260 {
                  let v261 = (v254 == 0u);
                  if v261 {
                    let v262 = bitcast<f32>(v251);
                    p89 = v262;
                    break;
                  }
                  let v263 = f32(v254);
                  let v264 = v263 * 5.9604645E-8f;
                  let v265 = bitcast<u32>(v264);
                  let v266 = v265 | v251;
                  let v267 = bitcast<f32>(v266);
                  p89 = v267;
                  break;
                }
                let v268 = v253 + 112u;
                let v269 = v268 << 23u;
                let v270 = v251 | v269;
                let v271 = v254 << 13u;
                let v272 = v270 | v271;
                let v273 = bitcast<f32>(v272);
                p89 = v273;
                break;
              }
              p90 = p89;
              break;
            }
            let v274 = (v214 == 2u);
            if v274 {
              let v275 = p88 << 16u;
              let v276 = bitcast<f32>(v275);
              p90 = v276;
              break;
            }
            let v277 = bitcast<f32>(p88);
            p90 = v277;
            break;
          }
          p91 = p90;
        } else {
          p91 = 0.0f;
        }
        let v278 = v206 * 64u;
        let v279 = v278 + v207;
        Bs[v279] = p91;
        continuing {
          let v280 = p56 + 1u;
          p56 = v280;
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
        let v281 = (p73 < 16u);
        if !(v281) {
          break;
        }
        let v282 = v109 * 16u;
        let v283 = v282 + p73;
        let v284 = As[v283];
        let v285 = v109 + 16u;
        let v286 = v285 * 16u;
        let v287 = v286 + p73;
        let v288 = As[v287];
        let v289 = v109 + 32u;
        let v290 = v289 * 16u;
        let v291 = v290 + p73;
        let v292 = As[v291];
        let v293 = v109 + 48u;
        let v294 = v293 * 16u;
        let v295 = v294 + p73;
        let v296 = As[v295];
        let v297 = p73 * 64u;
        let v298 = v297 + v108;
        let v299 = Bs[v298];
        let v300 = v298 + 16u;
        let v301 = Bs[v300];
        let v302 = v298 + 32u;
        let v303 = Bs[v302];
        let v304 = v298 + 48u;
        let v305 = Bs[v304];
        let v306 = v284 * v299;
        let v307 = p57 + v306;
        let v308 = v284 * v301;
        let v309 = p58 + v308;
        let v310 = v284 * v303;
        let v311 = p59 + v310;
        let v312 = v284 * v305;
        let v313 = p60 + v312;
        let v314 = v288 * v299;
        let v315 = p61 + v314;
        let v316 = v288 * v301;
        let v317 = p62 + v316;
        let v318 = v288 * v303;
        let v319 = p63 + v318;
        let v320 = v288 * v305;
        let v321 = p64 + v320;
        let v322 = v292 * v299;
        let v323 = p65 + v322;
        let v324 = v292 * v301;
        let v325 = p66 + v324;
        let v326 = v292 * v303;
        let v327 = p67 + v326;
        let v328 = v292 * v305;
        let v329 = p68 + v328;
        let v330 = v296 * v299;
        let v331 = p69 + v330;
        let v332 = v296 * v301;
        let v333 = p70 + v332;
        let v334 = v296 * v303;
        let v335 = p71 + v334;
        let v336 = v296 * v305;
        let v337 = p72 + v336;
        continuing {
          let v338 = p73 + 1u;
          p57 = v307;
          p58 = v309;
          p59 = v311;
          p60 = v313;
          p61 = v315;
          p62 = v317;
          p63 = v319;
          p64 = v321;
          p65 = v323;
          p66 = v325;
          p67 = v327;
          p68 = v329;
          p69 = v331;
          p70 = v333;
          p71 = v335;
          p72 = v337;
          p73 = v338;
        }
      }
      workgroupBarrier();
      continuing {
        let v339 = p18 + 16u;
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
        p18 = v339;
      }
    }
    let v340 = array<f32, 16>(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17);
    l0_acc = v340;
    p19 = f32();
    p20 = 0u;
    loop {
      let v341 = (p20 < 4u);
      if !(v341) {
        break;
      }
      p21 = p19;
      p22 = 0u;
      loop {
        let v342 = (p22 < 4u);
        if !(v342) {
          break;
        }
        let v343 = v103 * 64u;
        let v344 = v343 + v109;
        let v345 = 16u * p20;
        let v346 = v344 + v345;
        let v347 = v104 * 64u;
        let v348 = v347 + v108;
        let v349 = 16u * p22;
        let v350 = v348 + v349;
        let v351 = gp[0][1];
        let v352 = (v346 < v351);
        if v352 {
          let v353 = gp[0][2];
          let v354 = (v350 < v353);
          p23 = v354;
        } else {
          p23 = v352;
        }
        if p23 {
          let v355 = gp[2][2];
          let v356 = v346 * v355;
          let v357 = v126 + v356;
          let v358 = v357 + v350;
          let v359 = bitcast<f32>(gp[1][2]);
          let v360 = p20 * 4u;
          let v361 = v360 + p22;
          let v362 = l0_acc[v361];
          let v363 = v359 * v362;
          let v364 = bitcast<f32>(gp[1][3]);
          let v365 = (v364 != 0.0f);
          if v365 {
            let v366 = v358 * 4u;
            let v367 = v366 >> 2u;
            let v368 = GC[(v367 * 4u) >> 2u];
            let v369 = bitcast<f32>(v368);
            let v370 = v364 * v369;
            let v371 = v363 + v370;
            p24 = v371;
          } else {
            p24 = v363;
          }
          let v372 = gp[4][1];
          let v373 = (v372 != 0u);
          if v373 {
            let v374 = gp[4][2];
            let v375 = gp[4][3];
            let v376 = (v375 != 0u);
            if v376 {
              p25 = v346;
            } else {
              p25 = v350;
            }
            let v377 = v374 + p25;
            let v378 = v377 * 4u;
            let v379 = v378 >> 2u;
            let v380 = GBias[(v379 * 4u) >> 2u];
            let v381 = bitcast<f32>(v380);
            let v382 = p24 + v381;
            p26 = v382;
          } else {
            p26 = p24;
          }
          let v383 = gp[5][0];
          let v384 = (v383 != 255u);
          if v384 {
            let v385 = bitcast<f32>(gp[5][1]);
            let v386 = bitcast<f32>(gp[5][2]);
            loop {
              switch v383 {
                case 1u: {
                  let v387 = bitcast<u32>(p26);
                  let v388 = v387 ^ 2147483648u;
                  let v389 = bitcast<f32>(v388);
                  p50 = v389;
                  p51 = true;
                }
                case 2u: {
                  let v390 = bitcast<u32>(p26);
                  let v391 = v390 & 2147483647u;
                  let v392 = bitcast<f32>(v391);
                  p50 = v392;
                  p51 = true;
                }
                case 3u: {
                  let v393 = sqrt(p26);
                  p50 = v393;
                  p51 = true;
                }
                case 4u: {
                  let v394 = 1.0f / p26;
                  p50 = v394;
                  p51 = true;
                }
                case 5u: {
                  let v395 = exp(p26);
                  p50 = v395;
                  p51 = true;
                }
                case 6u: {
                  let v396 = log(p26);
                  p50 = v396;
                  p51 = true;
                }
                case 7u: {
                  let v397 = abs(p26);
                  let v398 = min(v397, 20.0f);
                  let v399 = -2.0f * v398;
                  let v400 = exp(v399);
                  let v401 = 1.0f - v400;
                  let v402 = 1.0f + v400;
                  let v403 = v401 / v402;
                  let v404 = (p26 < 0.0f);
                  if v404 {
                    let v405 = -v403;
                    p49 = v405;
                  } else {
                    let v406 = bitcast<u32>(p26);
                    let v407 = v406 & 2139095040u;
                    let v408 = (v407 == 2139095040u);
                    if v408 {
                      let v409 = v406 & 8388607u;
                      let v410 = (v409 != 0u);
                      p47 = v410;
                    } else {
                      p47 = v408;
                    }
                    if p47 {
                      p48 = p26;
                    } else {
                      p48 = v403;
                    }
                    p49 = p48;
                  }
                  p50 = p49;
                  p51 = true;
                }
                case 8u: {
                  loop {
                    let v411 = abs(p26);
                    let v412 = (v411 >= 3.9f);
                    if v412 {
                      let v413 = (p26 < 0.0f);
                      if v413 {
                        p45 = -1.0f;
                      } else {
                        p45 = 1.0f;
                      }
                      p46 = p45;
                      break;
                    }
                    let v414 = v411 * v411;
                    p40 = v411;
                    p41 = v411;
                    p42 = 0u;
                    loop {
                      let v415 = (p42 < 80u);
                      if !(v415) {
                        p43 = p41;
                        break;
                      }
                      let v416 = 2.0f * v414;
                      let v417 = p40 * v416;
                      let v418 = 2u * p42;
                      let v419 = v418 + 3u;
                      let v420 = f32(v419);
                      let v421 = v417 / v420;
                      let v422 = p41 + v421;
                      let v423 = v422 * 1E-8f;
                      let v424 = (v421 < v423);
                      if v424 {
                        p43 = v422;
                        break;
                      }
                      continuing {
                        let v425 = p42 + 1u;
                        p40 = v421;
                        p41 = v422;
                        p42 = v425;
                      }
                    }
                    let v426 = -v414;
                    let v427 = exp(v426);
                    let v428 = 1.1283792f * v427;
                    let v429 = v428 * p43;
                    let v430 = (p26 < 0.0f);
                    if v430 {
                      let v431 = -v429;
                      p44 = v431;
                    } else {
                      p44 = v429;
                    }
                    p46 = p44;
                    break;
                  }
                  p50 = p46;
                  p51 = true;
                }
                case 9u: {
                  let v432 = -p26;
                  let v433 = exp(v432);
                  let v434 = 1.0f + v433;
                  let v435 = 1.0f / v434;
                  p50 = v435;
                  p51 = true;
                }
                case 10u: {
                  let v436 = bitcast<u32>(p26);
                  let v437 = v436 & 2139095040u;
                  let v438 = (v437 == 2139095040u);
                  if v438 {
                    let v439 = v436 & 8388607u;
                    let v440 = (v439 != 0u);
                    p38 = v440;
                  } else {
                    p38 = v438;
                  }
                  if p38 {
                    p39 = p26;
                  } else {
                    let v441 = max(p26, 0.0f);
                    p39 = v441;
                  }
                  p50 = p39;
                  p51 = true;
                }
                case 11u: {
                  let v442 = p26 * 0.70710677f;
                  loop {
                    let v443 = abs(v442);
                    let v444 = (v443 >= 3.9f);
                    if v444 {
                      let v445 = (v442 < 0.0f);
                      if v445 {
                        p36 = -1.0f;
                      } else {
                        p36 = 1.0f;
                      }
                      p37 = p36;
                      break;
                    }
                    let v446 = v443 * v443;
                    p31 = v443;
                    p32 = v443;
                    p33 = 0u;
                    loop {
                      let v447 = (p33 < 80u);
                      if !(v447) {
                        p34 = p32;
                        break;
                      }
                      let v448 = 2.0f * v446;
                      let v449 = p31 * v448;
                      let v450 = 2u * p33;
                      let v451 = v450 + 3u;
                      let v452 = f32(v451);
                      let v453 = v449 / v452;
                      let v454 = p32 + v453;
                      let v455 = v454 * 1E-8f;
                      let v456 = (v453 < v455);
                      if v456 {
                        p34 = v454;
                        break;
                      }
                      continuing {
                        let v457 = p33 + 1u;
                        p31 = v453;
                        p32 = v454;
                        p33 = v457;
                      }
                    }
                    let v458 = -v446;
                    let v459 = exp(v458);
                    let v460 = 1.1283792f * v459;
                    let v461 = v460 * p34;
                    let v462 = (v442 < 0.0f);
                    if v462 {
                      let v463 = -v461;
                      p35 = v463;
                    } else {
                      p35 = v461;
                    }
                    p37 = p35;
                    break;
                  }
                  let v464 = 1.0f + p37;
                  let v465 = p26 * 0.5f;
                  let v466 = v465 * v464;
                  p50 = v466;
                  p51 = true;
                }
                case 12u: {
                  let v467 = p26 * p26;
                  let v468 = v467 * p26;
                  let v469 = 0.044715f * v468;
                  let v470 = p26 + v469;
                  let v471 = 0.7978846f * v470;
                  let v472 = abs(v471);
                  let v473 = min(v472, 20.0f);
                  let v474 = -2.0f * v473;
                  let v475 = exp(v474);
                  let v476 = 1.0f - v475;
                  let v477 = 1.0f + v475;
                  let v478 = v476 / v477;
                  let v479 = (v471 < 0.0f);
                  if v479 {
                    let v480 = -v478;
                    p30 = v480;
                  } else {
                    let v481 = bitcast<u32>(v471);
                    let v482 = v481 & 2139095040u;
                    let v483 = (v482 == 2139095040u);
                    if v483 {
                      let v484 = v481 & 8388607u;
                      let v485 = (v484 != 0u);
                      p28 = v485;
                    } else {
                      p28 = v483;
                    }
                    if p28 {
                      p29 = v471;
                    } else {
                      p29 = v478;
                    }
                    p30 = p29;
                  }
                  let v486 = 1.0f + p30;
                  let v487 = 0.5f * p26;
                  let v488 = v487 * v486;
                  p50 = v488;
                  p51 = true;
                }
                case 13u: {
                  let v489 = -p26;
                  let v490 = exp(v489);
                  let v491 = 1.0f + v490;
                  let v492 = p26 / v491;
                  p50 = v492;
                  p51 = true;
                }
                case 14u: {
                  let v493 = v385 * p26;
                  let v494 = v493 + v386;
                  let v495 = min(1.0f, v494);
                  let v496 = max(0.0f, v495);
                  p50 = v496;
                  p51 = true;
                }
                case 15u: {
                  let v497 = p26 / 6.0f;
                  let v498 = v497 + 0.5f;
                  let v499 = min(1.0f, v498);
                  let v500 = max(0.0f, v499);
                  let v501 = p26 * v500;
                  p50 = v501;
                  p51 = true;
                }
                case 16u: {
                  let v502 = max(p26, v385);
                  let v503 = min(v502, v386);
                  p50 = v503;
                  p51 = true;
                }
                case 17u: {
                  let v504 = (p26 >= 0.0f);
                  if v504 {
                    p27 = p26;
                  } else {
                    let v505 = v385 * p26;
                    p27 = v505;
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
          let v506 = v358 * 4u;
          let v507 = v506 >> 2u;
          let v508 = bitcast<u32>(p54);
          GC[(v507 * 4u) >> 2u] = v508;
          p55 = p53;
        } else {
          p55 = p21;
        }
        continuing {
          let v509 = p22 + 1u;
          p21 = p55;
          p22 = v509;
        }
      }
      continuing {
        let v510 = p20 + 1u;
        p19 = p21;
        p20 = v510;
      }
    }
    break;
  }
  return;
}
