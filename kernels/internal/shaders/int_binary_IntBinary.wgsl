@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> IA: array<u32>;
@group(0) @binding(1) var<storage, read_write> IB: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntBinary(@builtin(workgroup_id) a_IntBinary_gid: vec3<u32>, @builtin(local_invocation_id) a_IntBinary_tid: vec3<u32>) {
  var p1: u32;
  var p2: i32;
  var p3: u32;
  var p4: u32;
  var p5: bool;
  var p6: bool;
  var p7: bool;
  var p8: i32;
  var p9: u32;
  var p10: bool;
  var p11: u32;
  var p12: bool;
  var p13: bool;
  var p14: bool;
  var p15: u32;
  var p16: u32;
  var p17: bool;
  var p18: bool;
  var p19: bool;
  var p20: u32;
  var p21: u32;
  var p22: u32;
  var p23: u32;
  var p24: u32;
  var p25: u32;
  var p26: u32;
  var p27: bool;
  var p28: bool;
  var p29: bool;
  var p30: bool;
  var p31: u32;
  var p32: u32;
  var p33: u32;
  var p34: u32;
  var p35: u32;
  var p36: u32;
  var p37: bool;
  var p38: i32;
  var p39: u32;
  var p40: u32;
  var p41: u32;
  var p42: bool;
  var p43: bool;
  var p44: u32;
  var p45: u32;
  var p46: u32;
  var p47: u32;
  var p48: u32;
  var p49: u32;
  var p50: u32;
  var p51: u32;
  var p52: u32;
  var p53: bool;
  var p54: bool;
  var p55: u32;
  var p56: u32;
  var p57: u32;
  var p58: u32;
  var p59: u32;
  var p60: u32;
  var p61: u32;
  var p62: u32;
  var p63: u32;
  var p64: bool;
  var p65: i32;
  var p66: u32;
  var p67: u32;
  var p68: u32;
  var p69: u32;
  var p70: u32;
  var p71: bool;
  var p72: bool;
  var p73: u32;
  var p74: u32;
  var p75: u32;
  var p76: u32;
  var p77: u32;
  var p78: u32;
  var p79: u32;
  var p80: u32;
  var p81: u32;
  var p82: u32;
  var p83: u32;
  var p84: u32;
  var p85: u32;
  var p86: u32;
  var p87: u32;
  var p88: u32;
  let v88 = a_IntBinary_gid;
  let v89 = a_IntBinary_tid;
  loop {
    let v90 = ip[1][2];
    let v91 = v88[1];
    let v92 = v91 * v90;
    let v93 = v88[0];
    let v94 = v92 + v93;
    let v95 = v94 * 256u;
    let v96 = v89[0];
    let v97 = v95 + v96;
    let v98 = ip[0][0];
    let v99 = (v97 >= v98);
    if v99 {
      break;
    }
    let v100 = ip[0][1];
    let v101 = ip[0][2];
    p1 = v97;
    p2 = 5i;
    p3 = v100;
    p4 = v101;
    loop {
      let v102 = (p2 >= 0i);
      if !(v102) {
        break;
      }
      let v103 = ip[((u32(p2)) * 4u + 48u) >> 4u][(((u32(p2)) * 4u + 48u) >> 2u) & 3u];
      let v104 = p1 % v103;
      let v105 = p1 / v103;
      let v106 = ip[((u32(p2)) * 4u + 72u) >> 4u][(((u32(p2)) * 4u + 72u) >> 2u) & 3u];
      let v107 = v104 * v106;
      let v108 = p3 + v107;
      let v109 = ip[((u32(p2)) * 4u + 96u) >> 4u][(((u32(p2)) * 4u + 96u) >> 2u) & 3u];
      let v110 = v104 * v109;
      let v111 = p4 + v110;
      continuing {
        let v112 = p2 - 1i;
        p1 = v105;
        p2 = v112;
        p3 = v108;
        p4 = v111;
      }
    }
    let v113 = ip[1][1];
    let v114 = (v113 == 5u);
    if v114 {
      let v115 = ip[0][3];
      let v116 = v115 + v97;
      let v117 = ip[1][0];
      let v118 = p3 * 8u;
      let v119 = v118 >> 2u;
      let v120 = IA[(v119 * 4u) >> 2u];
      let v121 = v118 + 4u;
      let v122 = v121 >> 2u;
      let v123 = IA[(v122 * 4u) >> 2u];
      let v124 = p4 * 8u;
      let v125 = v124 >> 2u;
      let v126 = IB[(v125 * 4u) >> 2u];
      let v127 = v124 + 4u;
      let v128 = v127 >> 2u;
      let v129 = IB[(v128 * 4u) >> 2u];
      loop {
        switch v117 {
          case 0u: {
            let v130 = v120 + v126;
            let v131 = v123 + v129;
            let v132 = (v130 < v120);
            if v132 {
              p24 = 1u;
            } else {
              p24 = 0u;
            }
            let v133 = v131 + p24;
            p25 = v130;
            p26 = v133;
            p27 = true;
          }
          case 1u: {
            let v134 = ~v126;
            let v135 = v134 + 1u;
            let v136 = ~v129;
            let v137 = (v135 == 0u);
            if v137 {
              p22 = 1u;
            } else {
              p22 = 0u;
            }
            let v138 = v136 + p22;
            let v139 = v120 + v135;
            let v140 = v123 + v138;
            let v141 = (v139 < v120);
            if v141 {
              p23 = 1u;
            } else {
              p23 = 0u;
            }
            let v142 = v140 + p23;
            p25 = v139;
            p26 = v142;
            p27 = true;
          }
          case 2u: {
            let v143 = v120 & 65535u;
            let v144 = v120 >> 16u;
            let v145 = v126 & 65535u;
            let v146 = v126 >> 16u;
            let v147 = v143 * v145;
            let v148 = v143 * v146;
            let v149 = v144 * v145;
            let v150 = v144 * v146;
            let v151 = v147 >> 16u;
            let v152 = v148 & 65535u;
            let v153 = v151 + v152;
            let v154 = v149 & 65535u;
            let v155 = v153 + v154;
            let v156 = v147 & 65535u;
            let v157 = v155 << 16u;
            let v158 = v156 | v157;
            let v159 = v148 >> 16u;
            let v160 = v150 + v159;
            let v161 = v149 >> 16u;
            let v162 = v160 + v161;
            let v163 = v155 >> 16u;
            let v164 = v162 + v163;
            let v165 = v120 * v129;
            let v166 = v123 * v126;
            let v167 = v165 + v166;
            let v168 = v164 + v167;
            p25 = v158;
            p26 = v168;
            p27 = true;
          }
          case 6u: {
            loop {
              let v169 = v129 & 2147483648u;
              let v170 = (v169 != 0u);
              let v171 = v123 & 2147483648u;
              let v172 = (v171 != 0u);
              let v173 = (v170 != v172);
              if v173 {
                p19 = v170;
                break;
              }
              let v174 = (v129 < v123);
              if v174 {
                p18 = v174;
              } else {
                let v175 = (v129 == v123);
                if v175 {
                  let v176 = (v126 < v120);
                  p17 = v176;
                } else {
                  p17 = v175;
                }
                p18 = p17;
              }
              p19 = p18;
              break;
            }
            if p19 {
              p20 = v126;
              p21 = v129;
            } else {
              p20 = v120;
              p21 = v123;
            }
            p25 = p20;
            p26 = p21;
            p27 = true;
          }
          case 7u: {
            loop {
              let v177 = v123 & 2147483648u;
              let v178 = (v177 != 0u);
              let v179 = v129 & 2147483648u;
              let v180 = (v179 != 0u);
              let v181 = (v178 != v180);
              if v181 {
                p14 = v178;
                break;
              }
              let v182 = (v123 < v129);
              if v182 {
                p13 = v182;
              } else {
                let v183 = (v123 == v129);
                if v183 {
                  let v184 = (v120 < v126);
                  p12 = v184;
                } else {
                  p12 = v183;
                }
                p13 = p12;
              }
              p14 = p13;
              break;
            }
            if p14 {
              p15 = v126;
              p16 = v129;
            } else {
              p15 = v120;
              p16 = v123;
            }
            p25 = p15;
            p26 = p16;
            p27 = true;
          }
          default: {
            p25 = u32();
            p26 = u32();
            p27 = false;
          }
        }
        if p27 {
          p87 = p25;
          p88 = p26;
          break;
        }
        let v185 = v126 | v129;
        let v186 = (v185 == 0u);
        let v187 = (v126 == 4294967295u);
        if v187 {
          let v188 = (v129 == 4294967295u);
          p28 = v188;
        } else {
          p28 = v187;
        }
        let v189 = (v117 != 5u);
        if v189 {
          let v190 = (v117 != 4u);
          p29 = v190;
        } else {
          p29 = v189;
        }
        if p29 {
          let v191 = (v117 != 3u);
          p30 = v191;
        } else {
          p30 = p29;
        }
        if p30 {
          p87 = 0u;
          p88 = 0u;
          break;
        }
        if v186 {
          p87 = 0u;
          p88 = 0u;
          break;
        }
        let v192 = (v117 == 3u);
        if v192 {
          if p28 {
            let v193 = ~v120;
            let v194 = v193 + 1u;
            let v195 = ~v123;
            let v196 = (v194 == 0u);
            if v196 {
              p86 = 1u;
            } else {
              p86 = 0u;
            }
            let v197 = v195 + p86;
            p87 = v194;
            p88 = v197;
            break;
          }
          let v198 = v123 & 2147483648u;
          let v199 = (v198 != 0u);
          if v199 {
            let v200 = ~v120;
            let v201 = v200 + 1u;
            let v202 = ~v123;
            let v203 = (v201 == 0u);
            if v203 {
              p58 = 1u;
            } else {
              p58 = 0u;
            }
            let v204 = v202 + p58;
            p59 = v201;
            p60 = v204;
          } else {
            p59 = v120;
            p60 = v123;
          }
          let v205 = v129 & 2147483648u;
          let v206 = (v205 != 0u);
          if v206 {
            let v207 = ~v126;
            let v208 = v207 + 1u;
            let v209 = ~v129;
            let v210 = (v208 == 0u);
            if v210 {
              p61 = 1u;
            } else {
              p61 = 0u;
            }
            let v211 = v209 + p61;
            p62 = v208;
            p63 = v211;
          } else {
            p62 = v126;
            p63 = v129;
          }
          loop {
            let v212 = (p60 == 0u);
            if v212 {
              let v213 = (p63 == 0u);
              p64 = v213;
            } else {
              p64 = v212;
            }
            if p64 {
              let v214 = p59 / p62;
              p81 = v214;
              p82 = 0u;
              break;
            }
            p65 = 63i;
            p66 = 0u;
            p67 = 0u;
            p68 = 0u;
            p69 = 0u;
            loop {
              let v215 = (p65 >= 0i);
              if !(v215) {
                break;
              }
              let v216 = p69 << 1u;
              let v217 = p68 >> 31u;
              let v218 = v216 | v217;
              let v219 = p68 << 1u;
              let v220 = (p65 >= 32i);
              if v220 {
                let v221 = p65 - 32i;
                let v222 = u32(v221);
                let v223 = v222 & 31u;
                let v224 = p60 >> v223;
                let v225 = v224 & 1u;
                p70 = v225;
              } else {
                let v226 = u32(p65);
                let v227 = v226 & 31u;
                let v228 = p59 >> v227;
                let v229 = v228 & 1u;
                p70 = v229;
              }
              let v230 = v219 | p70;
              let v231 = (v218 < p63);
              if v231 {
                p72 = v231;
              } else {
                let v232 = (v218 == p63);
                if v232 {
                  let v233 = (v230 < p62);
                  p71 = v233;
                } else {
                  p71 = v232;
                }
                p72 = p71;
              }
              let v234 = !p72;
              if v234 {
                let v235 = ~p62;
                let v236 = v235 + 1u;
                let v237 = ~p63;
                let v238 = (v236 == 0u);
                if v238 {
                  p73 = 1u;
                } else {
                  p73 = 0u;
                }
                let v239 = v237 + p73;
                let v240 = v230 + v236;
                let v241 = v218 + v239;
                let v242 = (v240 < v230);
                if v242 {
                  p74 = 1u;
                } else {
                  p74 = 0u;
                }
                let v243 = v241 + p74;
                if v220 {
                  let v244 = p65 - 32i;
                  let v245 = u32(v244);
                  let v246 = v245 & 31u;
                  let v247 = 1u << v246;
                  let v248 = p67 | v247;
                  p75 = p66;
                  p76 = v248;
                } else {
                  let v249 = u32(p65);
                  let v250 = v249 & 31u;
                  let v251 = 1u << v250;
                  let v252 = p66 | v251;
                  p75 = v252;
                  p76 = p67;
                }
                p77 = p75;
                p78 = p76;
                p79 = v240;
                p80 = v243;
              } else {
                p77 = p66;
                p78 = p67;
                p79 = v230;
                p80 = v218;
              }
              continuing {
                let v253 = p65 - 1i;
                p65 = v253;
                p66 = p77;
                p67 = p78;
                p68 = p79;
                p69 = p80;
              }
            }
            p81 = p66;
            p82 = p67;
            break;
          }
          let v254 = (v199 != v206);
          if v254 {
            let v255 = ~p81;
            let v256 = v255 + 1u;
            let v257 = ~p82;
            let v258 = (v256 == 0u);
            if v258 {
              p83 = 1u;
            } else {
              p83 = 0u;
            }
            let v259 = v257 + p83;
            p84 = v256;
            p85 = v259;
          } else {
            p84 = p81;
            p85 = p82;
          }
          p87 = p84;
          p88 = p85;
          break;
        }
        if p28 {
          p87 = 0u;
          p88 = 0u;
          break;
        }
        let v260 = v123 & 2147483648u;
        let v261 = (v260 != 0u);
        if v261 {
          let v262 = ~v120;
          let v263 = v262 + 1u;
          let v264 = ~v123;
          let v265 = (v263 == 0u);
          if v265 {
            p31 = 1u;
          } else {
            p31 = 0u;
          }
          let v266 = v264 + p31;
          p32 = v263;
          p33 = v266;
        } else {
          p32 = v120;
          p33 = v123;
        }
        let v267 = v129 & 2147483648u;
        let v268 = (v267 != 0u);
        if v268 {
          let v269 = ~v126;
          let v270 = v269 + 1u;
          let v271 = ~v129;
          let v272 = (v270 == 0u);
          if v272 {
            p34 = 1u;
          } else {
            p34 = 0u;
          }
          let v273 = v271 + p34;
          p35 = v270;
          p36 = v273;
        } else {
          p35 = v126;
          p36 = v129;
        }
        loop {
          let v274 = (p33 == 0u);
          if v274 {
            let v275 = (p36 == 0u);
            p37 = v275;
          } else {
            p37 = v274;
          }
          if p37 {
            let v276 = p32 % p35;
            p48 = v276;
            p49 = 0u;
            break;
          }
          p38 = 63i;
          p39 = 0u;
          p40 = 0u;
          loop {
            let v277 = (p38 >= 0i);
            if !(v277) {
              break;
            }
            let v278 = p40 << 1u;
            let v279 = p39 >> 31u;
            let v280 = v278 | v279;
            let v281 = p39 << 1u;
            let v282 = (p38 >= 32i);
            if v282 {
              let v283 = p38 - 32i;
              let v284 = u32(v283);
              let v285 = v284 & 31u;
              let v286 = p33 >> v285;
              let v287 = v286 & 1u;
              p41 = v287;
            } else {
              let v288 = u32(p38);
              let v289 = v288 & 31u;
              let v290 = p32 >> v289;
              let v291 = v290 & 1u;
              p41 = v291;
            }
            let v292 = v281 | p41;
            let v293 = (v280 < p36);
            if v293 {
              p43 = v293;
            } else {
              let v294 = (v280 == p36);
              if v294 {
                let v295 = (v292 < p35);
                p42 = v295;
              } else {
                p42 = v294;
              }
              p43 = p42;
            }
            let v296 = !p43;
            if v296 {
              let v297 = ~p35;
              let v298 = v297 + 1u;
              let v299 = ~p36;
              let v300 = (v298 == 0u);
              if v300 {
                p44 = 1u;
              } else {
                p44 = 0u;
              }
              let v301 = v299 + p44;
              let v302 = v292 + v298;
              let v303 = v280 + v301;
              let v304 = (v302 < v292);
              if v304 {
                p45 = 1u;
              } else {
                p45 = 0u;
              }
              let v305 = v303 + p45;
              p46 = v302;
              p47 = v305;
            } else {
              p46 = v292;
              p47 = v280;
            }
            continuing {
              let v306 = p38 - 1i;
              p38 = v306;
              p39 = p46;
              p40 = p47;
            }
          }
          p48 = p39;
          p49 = p40;
          break;
        }
        if v261 {
          let v307 = ~p48;
          let v308 = v307 + 1u;
          let v309 = ~p49;
          let v310 = (v308 == 0u);
          if v310 {
            p50 = 1u;
          } else {
            p50 = 0u;
          }
          let v311 = v309 + p50;
          p51 = v308;
          p52 = v311;
        } else {
          p51 = p48;
          p52 = p49;
        }
        let v312 = (v117 == 4u);
        if v312 {
          let v313 = p51 | p52;
          let v314 = (v313 != 0u);
          p53 = v314;
        } else {
          p53 = v312;
        }
        if p53 {
          let v315 = (v261 != v268);
          p54 = v315;
        } else {
          p54 = p53;
        }
        if p54 {
          let v316 = p51 + v126;
          let v317 = p52 + v129;
          let v318 = (v316 < p51);
          if v318 {
            p55 = 1u;
          } else {
            p55 = 0u;
          }
          let v319 = v317 + p55;
          p56 = v316;
          p57 = v319;
        } else {
          p56 = p51;
          p57 = p52;
        }
        p87 = p56;
        p88 = p57;
        break;
      }
      let v320 = v116 * 8u;
      let v321 = v320 >> 2u;
      IO[(v321 * 4u) >> 2u] = p87;
      let v322 = v320 + 4u;
      let v323 = v322 >> 2u;
      IO[(v323 * 4u) >> 2u] = p88;
    } else {
      let v324 = ip[0][3];
      let v325 = v324 + v97;
      let v326 = v325 * 4u;
      let v327 = v326 >> 2u;
      let v328 = ip[1][0];
      let v329 = p3 * 4u;
      let v330 = v329 >> 2u;
      let v331 = IA[(v330 * 4u) >> 2u];
      let v332 = p4 * 4u;
      let v333 = v332 >> 2u;
      let v334 = IB[(v333 * 4u) >> 2u];
      loop {
        let v335 = i32(v331);
        let v336 = i32(v334);
        switch v328 {
          case 0u: {
            let v337 = v331 + v334;
            p9 = v337;
            p10 = true;
          }
          case 1u: {
            let v338 = v331 - v334;
            p9 = v338;
            p10 = true;
          }
          case 2u: {
            let v339 = v331 * v334;
            p9 = v339;
            p10 = true;
          }
          case 3u: {
            let v340 = (v336 == 0i);
            if v340 {
              p9 = 0u;
              p10 = true;
              break;
            }
            let v341 = (v336 == -1i);
            if v341 {
              let v342 = 0u - v331;
              p9 = v342;
              p10 = true;
              break;
            }
            let v343 = v335 / v336;
            let v344 = u32(v343);
            p9 = v344;
            p10 = true;
          }
          case 4u: {
            let v345 = (v336 == 0i);
            if v345 {
              p6 = v345;
            } else {
              let v346 = (v336 == -1i);
              p6 = v346;
            }
            if p6 {
              p9 = 0u;
              p10 = true;
              break;
            }
            let v347 = v335 / v336;
            let v348 = v347 * v336;
            let v349 = v335 - v348;
            let v350 = (v349 != 0i);
            if v350 {
              let v351 = (v349 < 0i);
              let v352 = (v336 < 0i);
              let v353 = (v351 != v352);
              p7 = v353;
            } else {
              p7 = v350;
            }
            if p7 {
              let v354 = v349 + v336;
              p8 = v354;
            } else {
              p8 = v349;
            }
            let v355 = u32(p8);
            p9 = v355;
            p10 = true;
          }
          case 5u: {
            let v356 = (v336 == 0i);
            if v356 {
              p5 = v356;
            } else {
              let v357 = (v336 == -1i);
              p5 = v357;
            }
            if p5 {
              p9 = 0u;
              p10 = true;
              break;
            }
            let v358 = v335 / v336;
            let v359 = v358 * v336;
            let v360 = v335 - v359;
            let v361 = u32(v360);
            p9 = v361;
            p10 = true;
          }
          case 6u: {
            let v362 = min(v335, v336);
            let v363 = u32(v362);
            p9 = v363;
            p10 = true;
          }
          default: {
            p9 = u32();
            p10 = false;
          }
        }
        if p10 {
          p11 = p9;
          break;
        }
        let v364 = max(v335, v336);
        let v365 = u32(v364);
        p11 = v365;
        break;
      }
      IO[(v327 * 4u) >> 2u] = p11;
    }
    break;
  }
  return;
}
