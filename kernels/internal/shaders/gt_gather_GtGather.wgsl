var<private> kErfInv: array<f32, 80>;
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
  var v471: u32;
  let v82 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v82;
  let v83 = a_GtGather_gid;
  let v84 = a_GtGather_tid;
  loop {
    let v85 = gp[1][3];
    let v86 = v83[1];
    let v87 = v86 * v85;
    let v88 = v83[0];
    let v89 = v87 + v88;
    let v90 = v89 * 256u;
    let v91 = v84[0];
    let v92 = v90 + v91;
    let v93 = (v92 == 0u);
    if v93 {
      let v94 = gp[2][0];
      let v95 = (v94 != 0u);
      p1 = v95;
    } else {
      p1 = v93;
    }
    if p1 {
      let v96 = gp[2][0];
      atomicStore(&GS[1], v96);
    }
    let v97 = gp[0][2];
    let v98 = (v97 == 8u);
    if v98 {
      let v99 = gp[0][1];
      let v100 = (v92 >= v99);
      if v100 {
        break;
      }
      loop {
        let v101 = gp[0][0];
        let v102 = (v101 == 0u);
        if v102 {
          let v103 = gp[2][3];
          let v104 = gp[3][0];
          let v105 = gp[3][1];
          let v106 = v92 % v104;
          let v107 = v92 / v104;
          let v108 = v107 % v105;
          let v109 = v107 / v105;
          let v110 = gp[0][3];
          let v111 = gp[1][1];
          let v112 = v111 + v108;
          loop {
            let v113 = (v110 == 8u);
            if v113 {
              let v114 = v112 * 8u;
              let v115 = v114 >> 2u;
              let v116 = GI[(v115 * 4u) >> 2u];
              let v117 = v114 + 4u;
              let v118 = v117 >> 2u;
              let v119 = GI[(v118 * 4u) >> 2u];
              let v120 = i32(v116);
              let v121 = v116 & 2147483648u;
              let v122 = (v121 != 0u);
              if v122 {
                p72 = 4294967295u;
              } else {
                p72 = 0u;
              }
              let v123 = (v119 == p72);
              p73 = v123;
              p74 = v120;
              break;
            }
            let v124 = v112 * 4u;
            let v125 = v124 >> 2u;
            let v126 = GI[(v125 * 4u) >> 2u];
            let v127 = i32(v126);
            p73 = true;
            p74 = v127;
            break;
          }
          let v128 = !p73;
          if v128 {
            p77 = u32();
            p78 = v128;
          } else {
            loop {
              let v129 = i32(v103);
              let v130 = (p74 < 0i);
              if v130 {
                let v131 = -v129;
                let v132 = (p74 < v131);
                if v132 {
                  p75 = false;
                  p76 = 0u;
                  break;
                }
                let v133 = p74 + v129;
                let v134 = u32(v133);
                p75 = true;
                p76 = v134;
                break;
              }
              let v135 = (p74 >= v129);
              if v135 {
                p75 = false;
                p76 = 0u;
                break;
              }
              let v136 = u32(p74);
              p75 = true;
              p76 = v136;
              break;
            }
            let v137 = !p75;
            p77 = p76;
            p78 = v137;
          }
          if p78 {
            let v138 = gp[2][0];
            let v139 = (v138 != 0u);
            if v139 {
              let v140 = atomicMin(&GS[0], v108);
            }
            p79 = false;
            p80 = 0u;
            break;
          }
          let v141 = gp[1][0];
          let v142 = v109 * v103;
          let v143 = v142 + p77;
          let v144 = v143 * v104;
          let v145 = v141 + v144;
          let v146 = v145 + v106;
          p79 = true;
          p80 = v146;
          break;
        }
        let v147 = (v101 == 1u);
        if v147 {
          let v148 = gp[2][2];
          let v149 = gp[2][3];
          let v150 = gp[1][0];
          p59 = v92;
          p60 = v150;
          p61 = 5i;
          loop {
            let v151 = (p61 >= 0i);
            if !(v151) {
              break;
            }
            let v152 = u32(p61);
            let v153 = (v152 < v148);
            if v153 {
              let v154 = 4i + p61;
              let v155 = gp[((u32(v154)) * 4u + 40u) >> 4u][(((u32(v154)) * 4u + 40u) >> 2u) & 3u];
              let v156 = p59 % v155;
              let v157 = p59 / v155;
              let v158 = (v152 != v149);
              if v158 {
                let v159 = 10i + p61;
                let v160 = gp[((u32(v159)) * 4u + 40u) >> 4u][(((u32(v159)) * 4u + 40u) >> 2u) & 3u];
                let v161 = v156 * v160;
                let v162 = p60 + v161;
                p69 = v162;
              } else {
                p69 = p60;
              }
              p70 = v157;
              p71 = p69;
            } else {
              p70 = p59;
              p71 = p60;
            }
            continuing {
              let v163 = p61 - 1i;
              p59 = p70;
              p60 = p71;
              p61 = v163;
            }
          }
          let v164 = gp[0][3];
          let v165 = gp[1][1];
          let v166 = v165 + v92;
          loop {
            let v167 = (v164 == 8u);
            if v167 {
              let v168 = v166 * 8u;
              let v169 = v168 >> 2u;
              let v170 = GI[(v169 * 4u) >> 2u];
              let v171 = v168 + 4u;
              let v172 = v171 >> 2u;
              let v173 = GI[(v172 * 4u) >> 2u];
              let v174 = i32(v170);
              let v175 = v170 & 2147483648u;
              let v176 = (v175 != 0u);
              if v176 {
                p62 = 4294967295u;
              } else {
                p62 = 0u;
              }
              let v177 = (v173 == p62);
              p63 = v177;
              p64 = v174;
              break;
            }
            let v178 = v166 * 4u;
            let v179 = v178 >> 2u;
            let v180 = GI[(v179 * 4u) >> 2u];
            let v181 = i32(v180);
            p63 = true;
            p64 = v181;
            break;
          }
          let v182 = !p63;
          if v182 {
            p67 = u32();
            p68 = v182;
          } else {
            let v183 = gp[3][0];
            loop {
              let v184 = i32(v183);
              let v185 = (p64 < 0i);
              if v185 {
                let v186 = -v184;
                let v187 = (p64 < v186);
                if v187 {
                  p65 = false;
                  p66 = 0u;
                  break;
                }
                let v188 = p64 + v184;
                let v189 = u32(v188);
                p65 = true;
                p66 = v189;
                break;
              }
              let v190 = (p64 >= v184);
              if v190 {
                p65 = false;
                p66 = 0u;
                break;
              }
              let v191 = u32(p64);
              p65 = true;
              p66 = v191;
              break;
            }
            let v192 = !p65;
            p67 = p66;
            p68 = v192;
          }
          if p68 {
            let v193 = gp[2][0];
            let v194 = (v193 != 0u);
            if v194 {
              let v195 = atomicMin(&GS[0], v92);
            }
            p79 = false;
            p80 = 0u;
            break;
          }
          let v196 = gp[3][1];
          let v197 = p67 * v196;
          let v198 = p60 + v197;
          p79 = true;
          p80 = v198;
          break;
        }
        let v199 = gp[2][2];
        let v200 = gp[3][0];
        let v201 = v92 / v200;
        let v202 = v92 % v200;
        let v203 = gp[1][0];
        let v204 = gp[2][3];
        let v205 = v201 / v204;
        let v206 = gp[3][1];
        let v207 = v205 * v206;
        let v208 = v203 + v207;
        let v209 = v208 + v202;
        p47 = v209;
        p48 = 0u;
        loop {
          let v210 = (p48 < 6u);
          if !(v210) {
            p49 = bool();
            p50 = false;
            break;
          }
          let v211 = (p48 < v199);
          if v211 {
            let v212 = gp[0][3];
            let v213 = gp[1][1];
            let v214 = v201 * v199;
            let v215 = v213 + v214;
            let v216 = v215 + p48;
            loop {
              let v217 = (v212 == 8u);
              if v217 {
                let v218 = v216 * 8u;
                let v219 = v218 >> 2u;
                let v220 = GI[(v219 * 4u) >> 2u];
                let v221 = v218 + 4u;
                let v222 = v221 >> 2u;
                let v223 = GI[(v222 * 4u) >> 2u];
                let v224 = i32(v220);
                let v225 = v220 & 2147483648u;
                let v226 = (v225 != 0u);
                if v226 {
                  p51 = 4294967295u;
                } else {
                  p51 = 0u;
                }
                let v227 = (v223 == p51);
                p52 = v227;
                p53 = v224;
                break;
              }
              let v228 = v216 * 4u;
              let v229 = v228 >> 2u;
              let v230 = GI[(v229 * 4u) >> 2u];
              let v231 = i32(v230);
              p52 = true;
              p53 = v231;
              break;
            }
            let v232 = !p52;
            if v232 {
              p56 = u32();
              p57 = v232;
            } else {
              let v233 = 4u + p48;
              let v234 = gp[(v233 * 4u + 40u) >> 4u][((v233 * 4u + 40u) >> 2u) & 3u];
              loop {
                let v235 = i32(v234);
                let v236 = (p53 < 0i);
                if v236 {
                  let v237 = -v235;
                  let v238 = (p53 < v237);
                  if v238 {
                    p54 = false;
                    p55 = 0u;
                    break;
                  }
                  let v239 = p53 + v235;
                  let v240 = u32(v239);
                  p54 = true;
                  p55 = v240;
                  break;
                }
                let v241 = (p53 >= v235);
                if v241 {
                  p54 = false;
                  p55 = 0u;
                  break;
                }
                let v242 = u32(p53);
                p54 = true;
                p55 = v242;
                break;
              }
              let v243 = !p54;
              p56 = p55;
              p57 = v243;
            }
            if p57 {
              let v244 = v214 + p48;
              let v245 = gp[2][0];
              let v246 = (v245 != 0u);
              if v246 {
                let v247 = atomicMin(&GS[0], v244);
              }
              p49 = false;
              p50 = true;
              break;
            }
            let v248 = 10u + p48;
            let v249 = gp[(v248 * 4u + 40u) >> 4u][((v248 * 4u + 40u) >> 2u) & 3u];
            let v250 = p56 * v249;
            let v251 = p47 + v250;
            p58 = v251;
          } else {
            p58 = p47;
          }
          continuing {
            let v252 = p48 + 1u;
            p47 = p58;
            p48 = v252;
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
        let v253 = p80 * 8u;
        let v254 = v253 >> 2u;
        let v255 = GD[(v254 * 4u) >> 2u];
        let v256 = v253 + 4u;
        let v257 = v256 >> 2u;
        let v258 = GD[(v257 * 4u) >> 2u];
        p81 = v255;
        p82 = v258;
      } else {
        p81 = 0u;
        p82 = 0u;
      }
      let v259 = gp[1][2];
      let v260 = v259 + v92;
      let v261 = v260 * 8u;
      let v262 = v261 >> 2u;
      GO[(v262 * 4u) >> 2u] = p81;
      let v263 = v261 + 4u;
      let v264 = v263 >> 2u;
      GO[(v264 * 4u) >> 2u] = p82;
      break;
    }
    let v265 = 4u / v97;
    let v266 = gp[1][2];
    let v267 = v266 / v265;
    let v268 = v92 + v267;
    let v269 = v268 * v265;
    let v270 = gp[0][1];
    let v271 = v266 + v270;
    let v272 = (v269 >= v271);
    if v272 {
      break;
    }
    let v273 = (v265 > 1u);
    if v273 {
      let v274 = v268 * 4u;
      let v275 = v274 >> 2u;
      let v276 = GO[(v275 * 4u) >> 2u];
      p2 = v276;
    } else {
      p2 = 0u;
    }
    p3 = bool();
    p4 = p2;
    p5 = 0u;
    loop {
      let v277 = (p5 < v265);
      if !(v277) {
        break;
      }
      let v278 = v269 + p5;
      let v279 = i32(v278);
      let v280 = i32(v266);
      let v281 = v279 - v280;
      let v282 = (v281 < 0i);
      if v282 {
        p6 = v282;
      } else {
        let v283 = i32(v270);
        let v284 = (v281 >= v283);
        p6 = v284;
      }
      if p6 {
        p45 = p3;
        p46 = p4;
        continue;
      }
      let v285 = u32(v281);
      loop {
        let v286 = gp[0][0];
        let v287 = (v286 == 0u);
        if v287 {
          let v288 = gp[2][3];
          let v289 = gp[3][0];
          let v290 = gp[3][1];
          let v291 = v285 % v289;
          let v292 = v285 / v289;
          let v293 = v292 % v290;
          let v294 = v292 / v290;
          let v295 = gp[0][3];
          let v296 = gp[1][1];
          let v297 = v296 + v293;
          loop {
            let v298 = (v295 == 8u);
            if v298 {
              let v299 = v297 * 8u;
              let v300 = v299 >> 2u;
              let v301 = GI[(v300 * 4u) >> 2u];
              let v302 = v299 + 4u;
              let v303 = v302 >> 2u;
              let v304 = GI[(v303 * 4u) >> 2u];
              let v305 = i32(v301);
              let v306 = v301 & 2147483648u;
              let v307 = (v306 != 0u);
              if v307 {
                p32 = 4294967295u;
              } else {
                p32 = 0u;
              }
              let v308 = (v304 == p32);
              p33 = v308;
              p34 = v305;
              break;
            }
            let v309 = v297 * 4u;
            let v310 = v309 >> 2u;
            let v311 = GI[(v310 * 4u) >> 2u];
            let v312 = i32(v311);
            p33 = true;
            p34 = v312;
            break;
          }
          let v313 = !p33;
          if v313 {
            p37 = u32();
            p38 = v313;
          } else {
            loop {
              let v314 = i32(v288);
              let v315 = (p34 < 0i);
              if v315 {
                let v316 = -v314;
                let v317 = (p34 < v316);
                if v317 {
                  p35 = false;
                  p36 = 0u;
                  break;
                }
                let v318 = p34 + v314;
                let v319 = u32(v318);
                p35 = true;
                p36 = v319;
                break;
              }
              let v320 = (p34 >= v314);
              if v320 {
                p35 = false;
                p36 = 0u;
                break;
              }
              let v321 = u32(p34);
              p35 = true;
              p36 = v321;
              break;
            }
            let v322 = !p35;
            p37 = p36;
            p38 = v322;
          }
          if p38 {
            let v323 = gp[2][0];
            let v324 = (v323 != 0u);
            if v324 {
              let v325 = atomicMin(&GS[0], v293);
            }
            p39 = false;
            p40 = 0u;
            break;
          }
          let v326 = gp[1][0];
          let v327 = v294 * v288;
          let v328 = v327 + p37;
          let v329 = v328 * v289;
          let v330 = v326 + v329;
          let v331 = v330 + v291;
          p39 = true;
          p40 = v331;
          break;
        }
        let v332 = (v286 == 1u);
        if v332 {
          let v333 = gp[2][2];
          let v334 = gp[2][3];
          let v335 = gp[1][0];
          p19 = v285;
          p20 = v335;
          p21 = 5i;
          loop {
            let v336 = (p21 >= 0i);
            if !(v336) {
              break;
            }
            let v337 = u32(p21);
            let v338 = (v337 < v333);
            if v338 {
              let v339 = 4i + p21;
              let v340 = gp[((u32(v339)) * 4u + 40u) >> 4u][(((u32(v339)) * 4u + 40u) >> 2u) & 3u];
              let v341 = p19 % v340;
              let v342 = p19 / v340;
              let v343 = (v337 != v334);
              if v343 {
                let v344 = 10i + p21;
                let v345 = gp[((u32(v344)) * 4u + 40u) >> 4u][(((u32(v344)) * 4u + 40u) >> 2u) & 3u];
                let v346 = v341 * v345;
                let v347 = p20 + v346;
                p29 = v347;
              } else {
                p29 = p20;
              }
              p30 = v342;
              p31 = p29;
            } else {
              p30 = p19;
              p31 = p20;
            }
            continuing {
              let v348 = p21 - 1i;
              p19 = p30;
              p20 = p31;
              p21 = v348;
            }
          }
          let v349 = gp[0][3];
          let v350 = gp[1][1];
          let v351 = v350 + v285;
          loop {
            let v352 = (v349 == 8u);
            if v352 {
              let v353 = v351 * 8u;
              let v354 = v353 >> 2u;
              let v355 = GI[(v354 * 4u) >> 2u];
              let v356 = v353 + 4u;
              let v357 = v356 >> 2u;
              let v358 = GI[(v357 * 4u) >> 2u];
              let v359 = i32(v355);
              let v360 = v355 & 2147483648u;
              let v361 = (v360 != 0u);
              if v361 {
                p22 = 4294967295u;
              } else {
                p22 = 0u;
              }
              let v362 = (v358 == p22);
              p23 = v362;
              p24 = v359;
              break;
            }
            let v363 = v351 * 4u;
            let v364 = v363 >> 2u;
            let v365 = GI[(v364 * 4u) >> 2u];
            let v366 = i32(v365);
            p23 = true;
            p24 = v366;
            break;
          }
          let v367 = !p23;
          if v367 {
            p27 = u32();
            p28 = v367;
          } else {
            let v368 = gp[3][0];
            loop {
              let v369 = i32(v368);
              let v370 = (p24 < 0i);
              if v370 {
                let v371 = -v369;
                let v372 = (p24 < v371);
                if v372 {
                  p25 = false;
                  p26 = 0u;
                  break;
                }
                let v373 = p24 + v369;
                let v374 = u32(v373);
                p25 = true;
                p26 = v374;
                break;
              }
              let v375 = (p24 >= v369);
              if v375 {
                p25 = false;
                p26 = 0u;
                break;
              }
              let v376 = u32(p24);
              p25 = true;
              p26 = v376;
              break;
            }
            let v377 = !p25;
            p27 = p26;
            p28 = v377;
          }
          if p28 {
            let v378 = gp[2][0];
            let v379 = (v378 != 0u);
            if v379 {
              let v380 = atomicMin(&GS[0], v285);
            }
            p39 = false;
            p40 = 0u;
            break;
          }
          let v381 = gp[3][1];
          let v382 = p27 * v381;
          let v383 = p20 + v382;
          p39 = true;
          p40 = v383;
          break;
        }
        let v384 = gp[2][2];
        let v385 = gp[3][0];
        let v386 = v285 / v385;
        let v387 = v285 % v385;
        let v388 = gp[1][0];
        let v389 = gp[2][3];
        let v390 = v386 / v389;
        let v391 = gp[3][1];
        let v392 = v390 * v391;
        let v393 = v388 + v392;
        let v394 = v393 + v387;
        p7 = v394;
        p8 = 0u;
        loop {
          let v395 = (p8 < 6u);
          if !(v395) {
            p9 = p3;
            p10 = false;
            break;
          }
          let v396 = (p8 < v384);
          if v396 {
            let v397 = gp[0][3];
            let v398 = gp[1][1];
            let v399 = v386 * v384;
            let v400 = v398 + v399;
            let v401 = v400 + p8;
            loop {
              let v402 = (v397 == 8u);
              if v402 {
                let v403 = v401 * 8u;
                let v404 = v403 >> 2u;
                let v405 = GI[(v404 * 4u) >> 2u];
                let v406 = v403 + 4u;
                let v407 = v406 >> 2u;
                let v408 = GI[(v407 * 4u) >> 2u];
                let v409 = i32(v405);
                let v410 = v405 & 2147483648u;
                let v411 = (v410 != 0u);
                if v411 {
                  p11 = 4294967295u;
                } else {
                  p11 = 0u;
                }
                let v412 = (v408 == p11);
                p12 = v412;
                p13 = v409;
                break;
              }
              let v413 = v401 * 4u;
              let v414 = v413 >> 2u;
              let v415 = GI[(v414 * 4u) >> 2u];
              let v416 = i32(v415);
              p12 = true;
              p13 = v416;
              break;
            }
            let v417 = !p12;
            if v417 {
              p16 = u32();
              p17 = v417;
            } else {
              let v418 = 4u + p8;
              let v419 = gp[(v418 * 4u + 40u) >> 4u][((v418 * 4u + 40u) >> 2u) & 3u];
              loop {
                let v420 = i32(v419);
                let v421 = (p13 < 0i);
                if v421 {
                  let v422 = -v420;
                  let v423 = (p13 < v422);
                  if v423 {
                    p14 = false;
                    p15 = 0u;
                    break;
                  }
                  let v424 = p13 + v420;
                  let v425 = u32(v424);
                  p14 = true;
                  p15 = v425;
                  break;
                }
                let v426 = (p13 >= v420);
                if v426 {
                  p14 = false;
                  p15 = 0u;
                  break;
                }
                let v427 = u32(p13);
                p14 = true;
                p15 = v427;
                break;
              }
              let v428 = !p14;
              p16 = p15;
              p17 = v428;
            }
            if p17 {
              let v429 = v399 + p8;
              let v430 = gp[2][0];
              let v431 = (v430 != 0u);
              if v431 {
                let v432 = atomicMin(&GS[0], v429);
              }
              p9 = false;
              p10 = true;
              break;
            }
            let v433 = 10u + p8;
            let v434 = gp[(v433 * 4u + 40u) >> 4u][((v433 * 4u + 40u) >> 2u) & 3u];
            let v435 = p16 * v434;
            let v436 = p7 + v435;
            p18 = v436;
          } else {
            p18 = p7;
          }
          continuing {
            let v437 = p8 + 1u;
            p7 = p18;
            p8 = v437;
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
          let v438 = (v97 == 4u);
          if v438 {
            let v439 = p40 * 4u;
            let v440 = v439 >> 2u;
            let v441 = GD[(v440 * 4u) >> 2u];
            p41 = v441;
            break;
          }
          let v442 = (v97 == 2u);
          if v442 {
            let v443 = p40 >> 1u;
            let v444 = v443 * 4u;
            let v445 = v444 >> 2u;
            let v446 = GD[(v445 * 4u) >> 2u];
            let v447 = p40 & 1u;
            let v448 = v447 * 16u;
            let v449 = v448 & 31u;
            let v450 = v446 >> v449;
            let v451 = v450 & 65535u;
            p41 = v451;
            break;
          }
          let v452 = p40 >> 2u;
          let v453 = v452 * 4u;
          let v454 = v453 >> 2u;
          let v455 = GD[(v454 * 4u) >> 2u];
          let v456 = p40 & 3u;
          let v457 = v456 * 8u;
          let v458 = v457 & 31u;
          let v459 = v455 >> v458;
          let v460 = v459 & 255u;
          p41 = v460;
          break;
        }
        p42 = p41;
      } else {
        p42 = 0u;
      }
      if v273 {
        let v461 = v97 * 8u;
        let v462 = p5 * v461;
        let v463 = (v97 == 2u);
        if v463 {
          p43 = 65535u;
        } else {
          p43 = 255u;
        }
        let v464 = v462 & 31u;
        let v465 = p43 << v464;
        let v466 = ~v465;
        let v467 = p4 & v466;
        let v468 = p42 << v464;
        let v469 = v468 & v465;
        let v470 = v467 | v469;
        p44 = v470;
      } else {
        p44 = p42;
      }
      p45 = p39;
      p46 = p44;
      continuing {
        v471 = p5 + 1u;
        p3 = p45;
        p4 = p46;
        p5 = v471;
      }
    }
    let v472 = v268 * 4u;
    let v473 = v472 >> 2u;
    GO[(v473 * 4u) >> 2u] = p4;
    break;
  }
  return;
}
