@group(0) @binding(4) var<uniform> gp: array<vec4<u32>, 7>;
@group(0) @binding(0) var<storage, read_write> GD: array<u32>;
@group(0) @binding(1) var<storage, read_write> GI: array<u32>;
@group(0) @binding(2) var<storage, read_write> GO: array<u32>;
@group(0) @binding(3) var<storage, read_write> GS: array<atomic<u32>>;

@compute @workgroup_size(256, 1, 1)
fn GtGather(@builtin(workgroup_id) a_GtGather_gid: vec3<u32>, @builtin(local_invocation_id) a_GtGather_tid: vec3<u32>) {
  var p1: bool;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: u32;
  var p6: bool;
  var p7: u32;
  var p8: u32;
  var p9: bool;
  var p10: bool;
  var p11: u32;
  var p12: bool;
  var p13: i32;
  var p14: bool;
  var p15: u32;
  var p16: u32;
  var p17: bool;
  var p18: u32;
  var p19: u32;
  var p20: u32;
  var p21: i32;
  var p22: u32;
  var p23: bool;
  var p24: i32;
  var p25: bool;
  var p26: u32;
  var p27: u32;
  var p28: bool;
  var p29: u32;
  var p30: u32;
  var p31: u32;
  var p32: u32;
  var p33: bool;
  var p34: i32;
  var p35: bool;
  var p36: u32;
  var p37: u32;
  var p38: bool;
  var p39: bool;
  var p40: u32;
  var p41: u32;
  var p42: u32;
  var p43: u32;
  var p44: u32;
  var p45: bool;
  var p46: u32;
  var p47: u32;
  var p48: u32;
  var p49: bool;
  var p50: bool;
  var p51: u32;
  var p52: bool;
  var p53: i32;
  var p54: bool;
  var p55: u32;
  var p56: u32;
  var p57: bool;
  var p58: u32;
  var p59: u32;
  var p60: u32;
  var p61: i32;
  var p62: u32;
  var p63: bool;
  var p64: i32;
  var p65: bool;
  var p66: u32;
  var p67: u32;
  var p68: bool;
  var p69: u32;
  var p70: u32;
  var p71: u32;
  var p72: u32;
  var p73: bool;
  var p74: i32;
  var p75: bool;
  var p76: u32;
  var p77: u32;
  var p78: bool;
  var p79: bool;
  var p80: u32;
  var p81: u32;
  var p82: u32;
  var v470: u32;
  let v82 = a_GtGather_gid;
  let v83 = a_GtGather_tid;
  loop {
    let v84 = gp[1][3];
    let v85 = v82[1];
    let v86 = v85 * v84;
    let v87 = v82[0];
    let v88 = v86 + v87;
    let v89 = v88 * 256u;
    let v90 = v83[0];
    let v91 = v89 + v90;
    let v92 = (v91 == 0u);
    if v92 {
      let v93 = gp[2][0];
      let v94 = (v93 != 0u);
      p1 = v94;
    } else {
      p1 = v92;
    }
    if p1 {
      let v95 = gp[2][0];
      atomicStore(&GS[1], v95);
    }
    let v96 = gp[0][2];
    let v97 = (v96 == 8u);
    if v97 {
      let v98 = gp[0][1];
      let v99 = (v91 >= v98);
      if v99 {
        break;
      }
      loop {
        let v100 = gp[0][0];
        let v101 = (v100 == 0u);
        if v101 {
          let v102 = gp[2][3];
          let v103 = gp[3][0];
          let v104 = gp[3][1];
          let v105 = v91 % v103;
          let v106 = v91 / v103;
          let v107 = v106 % v104;
          let v108 = v106 / v104;
          let v109 = gp[0][3];
          let v110 = gp[1][1];
          let v111 = v110 + v107;
          loop {
            let v112 = (v109 == 8u);
            if v112 {
              let v113 = v111 * 8u;
              let v114 = v113 >> 2u;
              let v115 = GI[(v114 * 4u) >> 2u];
              let v116 = v113 + 4u;
              let v117 = v116 >> 2u;
              let v118 = GI[(v117 * 4u) >> 2u];
              let v119 = i32(v115);
              let v120 = v115 & 2147483648u;
              let v121 = (v120 != 0u);
              if v121 {
                p72 = 4294967295u;
              } else {
                p72 = 0u;
              }
              let v122 = (v118 == p72);
              p73 = v122;
              p74 = v119;
              break;
            }
            let v123 = v111 * 4u;
            let v124 = v123 >> 2u;
            let v125 = GI[(v124 * 4u) >> 2u];
            let v126 = i32(v125);
            p73 = true;
            p74 = v126;
            break;
          }
          let v127 = !p73;
          if v127 {
            p77 = u32();
            p78 = v127;
          } else {
            loop {
              let v128 = i32(v102);
              let v129 = (p74 < 0i);
              if v129 {
                let v130 = -v128;
                let v131 = (p74 < v130);
                if v131 {
                  p75 = false;
                  p76 = 0u;
                  break;
                }
                let v132 = p74 + v128;
                let v133 = u32(v132);
                p75 = true;
                p76 = v133;
                break;
              }
              let v134 = (p74 >= v128);
              if v134 {
                p75 = false;
                p76 = 0u;
                break;
              }
              let v135 = u32(p74);
              p75 = true;
              p76 = v135;
              break;
            }
            let v136 = !p75;
            p77 = p76;
            p78 = v136;
          }
          if p78 {
            let v137 = gp[2][0];
            let v138 = (v137 != 0u);
            if v138 {
              let v139 = atomicMin(&GS[0], v107);
            }
            p79 = false;
            p80 = 0u;
            break;
          }
          let v140 = gp[1][0];
          let v141 = v108 * v102;
          let v142 = v141 + p77;
          let v143 = v142 * v103;
          let v144 = v140 + v143;
          let v145 = v144 + v105;
          p79 = true;
          p80 = v145;
          break;
        }
        let v146 = (v100 == 1u);
        if v146 {
          let v147 = gp[2][2];
          let v148 = gp[2][3];
          let v149 = gp[1][0];
          p59 = v91;
          p60 = v149;
          p61 = 5i;
          loop {
            let v150 = (p61 >= 0i);
            if !(v150) {
              break;
            }
            let v151 = u32(p61);
            let v152 = (v151 < v147);
            if v152 {
              let v153 = 4i + p61;
              let v154 = gp[((u32(v153)) * 4u + 40u) >> 4u][(((u32(v153)) * 4u + 40u) >> 2u) & 3u];
              let v155 = p59 % v154;
              let v156 = p59 / v154;
              let v157 = (v151 != v148);
              if v157 {
                let v158 = 10i + p61;
                let v159 = gp[((u32(v158)) * 4u + 40u) >> 4u][(((u32(v158)) * 4u + 40u) >> 2u) & 3u];
                let v160 = v155 * v159;
                let v161 = p60 + v160;
                p69 = v161;
              } else {
                p69 = p60;
              }
              p70 = v156;
              p71 = p69;
            } else {
              p70 = p59;
              p71 = p60;
            }
            continuing {
              let v162 = p61 - 1i;
              p59 = p70;
              p60 = p71;
              p61 = v162;
            }
          }
          let v163 = gp[0][3];
          let v164 = gp[1][1];
          let v165 = v164 + v91;
          loop {
            let v166 = (v163 == 8u);
            if v166 {
              let v167 = v165 * 8u;
              let v168 = v167 >> 2u;
              let v169 = GI[(v168 * 4u) >> 2u];
              let v170 = v167 + 4u;
              let v171 = v170 >> 2u;
              let v172 = GI[(v171 * 4u) >> 2u];
              let v173 = i32(v169);
              let v174 = v169 & 2147483648u;
              let v175 = (v174 != 0u);
              if v175 {
                p62 = 4294967295u;
              } else {
                p62 = 0u;
              }
              let v176 = (v172 == p62);
              p63 = v176;
              p64 = v173;
              break;
            }
            let v177 = v165 * 4u;
            let v178 = v177 >> 2u;
            let v179 = GI[(v178 * 4u) >> 2u];
            let v180 = i32(v179);
            p63 = true;
            p64 = v180;
            break;
          }
          let v181 = !p63;
          if v181 {
            p67 = u32();
            p68 = v181;
          } else {
            let v182 = gp[3][0];
            loop {
              let v183 = i32(v182);
              let v184 = (p64 < 0i);
              if v184 {
                let v185 = -v183;
                let v186 = (p64 < v185);
                if v186 {
                  p65 = false;
                  p66 = 0u;
                  break;
                }
                let v187 = p64 + v183;
                let v188 = u32(v187);
                p65 = true;
                p66 = v188;
                break;
              }
              let v189 = (p64 >= v183);
              if v189 {
                p65 = false;
                p66 = 0u;
                break;
              }
              let v190 = u32(p64);
              p65 = true;
              p66 = v190;
              break;
            }
            let v191 = !p65;
            p67 = p66;
            p68 = v191;
          }
          if p68 {
            let v192 = gp[2][0];
            let v193 = (v192 != 0u);
            if v193 {
              let v194 = atomicMin(&GS[0], v91);
            }
            p79 = false;
            p80 = 0u;
            break;
          }
          let v195 = gp[3][1];
          let v196 = p67 * v195;
          let v197 = p60 + v196;
          p79 = true;
          p80 = v197;
          break;
        }
        let v198 = gp[2][2];
        let v199 = gp[3][0];
        let v200 = v91 / v199;
        let v201 = v91 % v199;
        let v202 = gp[1][0];
        let v203 = gp[2][3];
        let v204 = v200 / v203;
        let v205 = gp[3][1];
        let v206 = v204 * v205;
        let v207 = v202 + v206;
        let v208 = v207 + v201;
        p47 = v208;
        p48 = 0u;
        loop {
          let v209 = (p48 < 6u);
          if !(v209) {
            p49 = bool();
            p50 = false;
            break;
          }
          let v210 = (p48 < v198);
          if v210 {
            let v211 = gp[0][3];
            let v212 = gp[1][1];
            let v213 = v200 * v198;
            let v214 = v212 + v213;
            let v215 = v214 + p48;
            loop {
              let v216 = (v211 == 8u);
              if v216 {
                let v217 = v215 * 8u;
                let v218 = v217 >> 2u;
                let v219 = GI[(v218 * 4u) >> 2u];
                let v220 = v217 + 4u;
                let v221 = v220 >> 2u;
                let v222 = GI[(v221 * 4u) >> 2u];
                let v223 = i32(v219);
                let v224 = v219 & 2147483648u;
                let v225 = (v224 != 0u);
                if v225 {
                  p51 = 4294967295u;
                } else {
                  p51 = 0u;
                }
                let v226 = (v222 == p51);
                p52 = v226;
                p53 = v223;
                break;
              }
              let v227 = v215 * 4u;
              let v228 = v227 >> 2u;
              let v229 = GI[(v228 * 4u) >> 2u];
              let v230 = i32(v229);
              p52 = true;
              p53 = v230;
              break;
            }
            let v231 = !p52;
            if v231 {
              p56 = u32();
              p57 = v231;
            } else {
              let v232 = 4u + p48;
              let v233 = gp[(v232 * 4u + 40u) >> 4u][((v232 * 4u + 40u) >> 2u) & 3u];
              loop {
                let v234 = i32(v233);
                let v235 = (p53 < 0i);
                if v235 {
                  let v236 = -v234;
                  let v237 = (p53 < v236);
                  if v237 {
                    p54 = false;
                    p55 = 0u;
                    break;
                  }
                  let v238 = p53 + v234;
                  let v239 = u32(v238);
                  p54 = true;
                  p55 = v239;
                  break;
                }
                let v240 = (p53 >= v234);
                if v240 {
                  p54 = false;
                  p55 = 0u;
                  break;
                }
                let v241 = u32(p53);
                p54 = true;
                p55 = v241;
                break;
              }
              let v242 = !p54;
              p56 = p55;
              p57 = v242;
            }
            if p57 {
              let v243 = v213 + p48;
              let v244 = gp[2][0];
              let v245 = (v244 != 0u);
              if v245 {
                let v246 = atomicMin(&GS[0], v243);
              }
              p49 = false;
              p50 = true;
              break;
            }
            let v247 = 10u + p48;
            let v248 = gp[(v247 * 4u + 40u) >> 4u][((v247 * 4u + 40u) >> 2u) & 3u];
            let v249 = p56 * v248;
            let v250 = p47 + v249;
            p58 = v250;
          } else {
            p58 = p47;
          }
          continuing {
            let v251 = p48 + 1u;
            p47 = p58;
            p48 = v251;
          }
        }
        if p50 {
          p79 = p49;
          p80 = 0u;
          break;
        }
        p79 = true;
        p80 = p47;
        break;
      }
      if p79 {
        let v252 = p80 * 8u;
        let v253 = v252 >> 2u;
        let v254 = GD[(v253 * 4u) >> 2u];
        let v255 = v252 + 4u;
        let v256 = v255 >> 2u;
        let v257 = GD[(v256 * 4u) >> 2u];
        p81 = v254;
        p82 = v257;
      } else {
        p81 = 0u;
        p82 = 0u;
      }
      let v258 = gp[1][2];
      let v259 = v258 + v91;
      let v260 = v259 * 8u;
      let v261 = v260 >> 2u;
      GO[(v261 * 4u) >> 2u] = p81;
      let v262 = v260 + 4u;
      let v263 = v262 >> 2u;
      GO[(v263 * 4u) >> 2u] = p82;
      break;
    }
    let v264 = 4u / v96;
    let v265 = gp[1][2];
    let v266 = v265 / v264;
    let v267 = v91 + v266;
    let v268 = v267 * v264;
    let v269 = gp[0][1];
    let v270 = v265 + v269;
    let v271 = (v268 >= v270);
    if v271 {
      break;
    }
    let v272 = (v264 > 1u);
    if v272 {
      let v273 = v267 * 4u;
      let v274 = v273 >> 2u;
      let v275 = GO[(v274 * 4u) >> 2u];
      p2 = v275;
    } else {
      p2 = 0u;
    }
    p3 = bool();
    p4 = p2;
    p5 = 0u;
    loop {
      let v276 = (p5 < v264);
      if !(v276) {
        break;
      }
      let v277 = v268 + p5;
      let v278 = i32(v277);
      let v279 = i32(v265);
      let v280 = v278 - v279;
      let v281 = (v280 < 0i);
      if v281 {
        p6 = v281;
      } else {
        let v282 = i32(v269);
        let v283 = (v280 >= v282);
        p6 = v283;
      }
      if p6 {
        p45 = p3;
        p46 = p4;
        continue;
      }
      let v284 = u32(v280);
      loop {
        let v285 = gp[0][0];
        let v286 = (v285 == 0u);
        if v286 {
          let v287 = gp[2][3];
          let v288 = gp[3][0];
          let v289 = gp[3][1];
          let v290 = v284 % v288;
          let v291 = v284 / v288;
          let v292 = v291 % v289;
          let v293 = v291 / v289;
          let v294 = gp[0][3];
          let v295 = gp[1][1];
          let v296 = v295 + v292;
          loop {
            let v297 = (v294 == 8u);
            if v297 {
              let v298 = v296 * 8u;
              let v299 = v298 >> 2u;
              let v300 = GI[(v299 * 4u) >> 2u];
              let v301 = v298 + 4u;
              let v302 = v301 >> 2u;
              let v303 = GI[(v302 * 4u) >> 2u];
              let v304 = i32(v300);
              let v305 = v300 & 2147483648u;
              let v306 = (v305 != 0u);
              if v306 {
                p32 = 4294967295u;
              } else {
                p32 = 0u;
              }
              let v307 = (v303 == p32);
              p33 = v307;
              p34 = v304;
              break;
            }
            let v308 = v296 * 4u;
            let v309 = v308 >> 2u;
            let v310 = GI[(v309 * 4u) >> 2u];
            let v311 = i32(v310);
            p33 = true;
            p34 = v311;
            break;
          }
          let v312 = !p33;
          if v312 {
            p37 = u32();
            p38 = v312;
          } else {
            loop {
              let v313 = i32(v287);
              let v314 = (p34 < 0i);
              if v314 {
                let v315 = -v313;
                let v316 = (p34 < v315);
                if v316 {
                  p35 = false;
                  p36 = 0u;
                  break;
                }
                let v317 = p34 + v313;
                let v318 = u32(v317);
                p35 = true;
                p36 = v318;
                break;
              }
              let v319 = (p34 >= v313);
              if v319 {
                p35 = false;
                p36 = 0u;
                break;
              }
              let v320 = u32(p34);
              p35 = true;
              p36 = v320;
              break;
            }
            let v321 = !p35;
            p37 = p36;
            p38 = v321;
          }
          if p38 {
            let v322 = gp[2][0];
            let v323 = (v322 != 0u);
            if v323 {
              let v324 = atomicMin(&GS[0], v292);
            }
            p39 = false;
            p40 = 0u;
            break;
          }
          let v325 = gp[1][0];
          let v326 = v293 * v287;
          let v327 = v326 + p37;
          let v328 = v327 * v288;
          let v329 = v325 + v328;
          let v330 = v329 + v290;
          p39 = true;
          p40 = v330;
          break;
        }
        let v331 = (v285 == 1u);
        if v331 {
          let v332 = gp[2][2];
          let v333 = gp[2][3];
          let v334 = gp[1][0];
          p19 = v284;
          p20 = v334;
          p21 = 5i;
          loop {
            let v335 = (p21 >= 0i);
            if !(v335) {
              break;
            }
            let v336 = u32(p21);
            let v337 = (v336 < v332);
            if v337 {
              let v338 = 4i + p21;
              let v339 = gp[((u32(v338)) * 4u + 40u) >> 4u][(((u32(v338)) * 4u + 40u) >> 2u) & 3u];
              let v340 = p19 % v339;
              let v341 = p19 / v339;
              let v342 = (v336 != v333);
              if v342 {
                let v343 = 10i + p21;
                let v344 = gp[((u32(v343)) * 4u + 40u) >> 4u][(((u32(v343)) * 4u + 40u) >> 2u) & 3u];
                let v345 = v340 * v344;
                let v346 = p20 + v345;
                p29 = v346;
              } else {
                p29 = p20;
              }
              p30 = v341;
              p31 = p29;
            } else {
              p30 = p19;
              p31 = p20;
            }
            continuing {
              let v347 = p21 - 1i;
              p19 = p30;
              p20 = p31;
              p21 = v347;
            }
          }
          let v348 = gp[0][3];
          let v349 = gp[1][1];
          let v350 = v349 + v284;
          loop {
            let v351 = (v348 == 8u);
            if v351 {
              let v352 = v350 * 8u;
              let v353 = v352 >> 2u;
              let v354 = GI[(v353 * 4u) >> 2u];
              let v355 = v352 + 4u;
              let v356 = v355 >> 2u;
              let v357 = GI[(v356 * 4u) >> 2u];
              let v358 = i32(v354);
              let v359 = v354 & 2147483648u;
              let v360 = (v359 != 0u);
              if v360 {
                p22 = 4294967295u;
              } else {
                p22 = 0u;
              }
              let v361 = (v357 == p22);
              p23 = v361;
              p24 = v358;
              break;
            }
            let v362 = v350 * 4u;
            let v363 = v362 >> 2u;
            let v364 = GI[(v363 * 4u) >> 2u];
            let v365 = i32(v364);
            p23 = true;
            p24 = v365;
            break;
          }
          let v366 = !p23;
          if v366 {
            p27 = u32();
            p28 = v366;
          } else {
            let v367 = gp[3][0];
            loop {
              let v368 = i32(v367);
              let v369 = (p24 < 0i);
              if v369 {
                let v370 = -v368;
                let v371 = (p24 < v370);
                if v371 {
                  p25 = false;
                  p26 = 0u;
                  break;
                }
                let v372 = p24 + v368;
                let v373 = u32(v372);
                p25 = true;
                p26 = v373;
                break;
              }
              let v374 = (p24 >= v368);
              if v374 {
                p25 = false;
                p26 = 0u;
                break;
              }
              let v375 = u32(p24);
              p25 = true;
              p26 = v375;
              break;
            }
            let v376 = !p25;
            p27 = p26;
            p28 = v376;
          }
          if p28 {
            let v377 = gp[2][0];
            let v378 = (v377 != 0u);
            if v378 {
              let v379 = atomicMin(&GS[0], v284);
            }
            p39 = false;
            p40 = 0u;
            break;
          }
          let v380 = gp[3][1];
          let v381 = p27 * v380;
          let v382 = p20 + v381;
          p39 = true;
          p40 = v382;
          break;
        }
        let v383 = gp[2][2];
        let v384 = gp[3][0];
        let v385 = v284 / v384;
        let v386 = v284 % v384;
        let v387 = gp[1][0];
        let v388 = gp[2][3];
        let v389 = v385 / v388;
        let v390 = gp[3][1];
        let v391 = v389 * v390;
        let v392 = v387 + v391;
        let v393 = v392 + v386;
        p7 = v393;
        p8 = 0u;
        loop {
          let v394 = (p8 < 6u);
          if !(v394) {
            p9 = p3;
            p10 = false;
            break;
          }
          let v395 = (p8 < v383);
          if v395 {
            let v396 = gp[0][3];
            let v397 = gp[1][1];
            let v398 = v385 * v383;
            let v399 = v397 + v398;
            let v400 = v399 + p8;
            loop {
              let v401 = (v396 == 8u);
              if v401 {
                let v402 = v400 * 8u;
                let v403 = v402 >> 2u;
                let v404 = GI[(v403 * 4u) >> 2u];
                let v405 = v402 + 4u;
                let v406 = v405 >> 2u;
                let v407 = GI[(v406 * 4u) >> 2u];
                let v408 = i32(v404);
                let v409 = v404 & 2147483648u;
                let v410 = (v409 != 0u);
                if v410 {
                  p11 = 4294967295u;
                } else {
                  p11 = 0u;
                }
                let v411 = (v407 == p11);
                p12 = v411;
                p13 = v408;
                break;
              }
              let v412 = v400 * 4u;
              let v413 = v412 >> 2u;
              let v414 = GI[(v413 * 4u) >> 2u];
              let v415 = i32(v414);
              p12 = true;
              p13 = v415;
              break;
            }
            let v416 = !p12;
            if v416 {
              p16 = u32();
              p17 = v416;
            } else {
              let v417 = 4u + p8;
              let v418 = gp[(v417 * 4u + 40u) >> 4u][((v417 * 4u + 40u) >> 2u) & 3u];
              loop {
                let v419 = i32(v418);
                let v420 = (p13 < 0i);
                if v420 {
                  let v421 = -v419;
                  let v422 = (p13 < v421);
                  if v422 {
                    p14 = false;
                    p15 = 0u;
                    break;
                  }
                  let v423 = p13 + v419;
                  let v424 = u32(v423);
                  p14 = true;
                  p15 = v424;
                  break;
                }
                let v425 = (p13 >= v419);
                if v425 {
                  p14 = false;
                  p15 = 0u;
                  break;
                }
                let v426 = u32(p13);
                p14 = true;
                p15 = v426;
                break;
              }
              let v427 = !p14;
              p16 = p15;
              p17 = v427;
            }
            if p17 {
              let v428 = v398 + p8;
              let v429 = gp[2][0];
              let v430 = (v429 != 0u);
              if v430 {
                let v431 = atomicMin(&GS[0], v428);
              }
              p9 = false;
              p10 = true;
              break;
            }
            let v432 = 10u + p8;
            let v433 = gp[(v432 * 4u + 40u) >> 4u][((v432 * 4u + 40u) >> 2u) & 3u];
            let v434 = p16 * v433;
            let v435 = p7 + v434;
            p18 = v435;
          } else {
            p18 = p7;
          }
          continuing {
            let v436 = p8 + 1u;
            p7 = p18;
            p8 = v436;
          }
        }
        if p10 {
          p39 = p9;
          p40 = 0u;
          break;
        }
        p39 = true;
        p40 = p7;
        break;
      }
      if p39 {
        loop {
          let v437 = (v96 == 4u);
          if v437 {
            let v438 = p40 * 4u;
            let v439 = v438 >> 2u;
            let v440 = GD[(v439 * 4u) >> 2u];
            p41 = v440;
            break;
          }
          let v441 = (v96 == 2u);
          if v441 {
            let v442 = p40 >> 1u;
            let v443 = v442 * 4u;
            let v444 = v443 >> 2u;
            let v445 = GD[(v444 * 4u) >> 2u];
            let v446 = p40 & 1u;
            let v447 = v446 * 16u;
            let v448 = v447 & 31u;
            let v449 = v445 >> v448;
            let v450 = v449 & 65535u;
            p41 = v450;
            break;
          }
          let v451 = p40 >> 2u;
          let v452 = v451 * 4u;
          let v453 = v452 >> 2u;
          let v454 = GD[(v453 * 4u) >> 2u];
          let v455 = p40 & 3u;
          let v456 = v455 * 8u;
          let v457 = v456 & 31u;
          let v458 = v454 >> v457;
          let v459 = v458 & 255u;
          p41 = v459;
          break;
        }
        p42 = p41;
      } else {
        p42 = 0u;
      }
      if v272 {
        let v460 = v96 * 8u;
        let v461 = p5 * v460;
        let v462 = (v96 == 2u);
        if v462 {
          p43 = 65535u;
        } else {
          p43 = 255u;
        }
        let v463 = v461 & 31u;
        let v464 = p43 << v463;
        let v465 = ~v464;
        let v466 = p4 & v465;
        let v467 = p42 << v463;
        let v468 = v467 & v464;
        let v469 = v466 | v468;
        p44 = v469;
      } else {
        p44 = p42;
      }
      p45 = p39;
      p46 = p44;
      continuing {
        v470 = p5 + 1u;
        p3 = p45;
        p4 = p46;
        p5 = v470;
      }
    }
    let v471 = v267 * 4u;
    let v472 = v471 >> 2u;
    GO[(v472 * 4u) >> 2u] = p4;
    break;
  }
  return;
}
