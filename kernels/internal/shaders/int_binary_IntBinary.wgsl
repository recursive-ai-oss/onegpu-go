var<private> kErfInv: array<f32, 80>;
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
  let v88 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v88;
  let v89 = a_IntBinary_gid;
  let v90 = a_IntBinary_tid;
  loop {
    let v91 = ip[1][2];
    let v92 = v89[1];
    let v93 = v92 * v91;
    let v94 = v89[0];
    let v95 = v93 + v94;
    let v96 = v95 * 256u;
    let v97 = v90[0];
    let v98 = v96 + v97;
    let v99 = ip[0][0];
    let v100 = (v98 >= v99);
    if v100 {
      break;
    }
    let v101 = ip[0][1];
    let v102 = ip[0][2];
    p1 = v98;
    p2 = 5i;
    p3 = v101;
    p4 = v102;
    loop {
      let v103 = (p2 >= 0i);
      if !(v103) {
        break;
      }
      let v104 = ip[((u32(p2)) * 4u + 48u) >> 4u][(((u32(p2)) * 4u + 48u) >> 2u) & 3u];
      let v105 = p1 % v104;
      let v106 = p1 / v104;
      let v107 = ip[((u32(p2)) * 4u + 72u) >> 4u][(((u32(p2)) * 4u + 72u) >> 2u) & 3u];
      let v108 = v105 * v107;
      let v109 = p3 + v108;
      let v110 = ip[((u32(p2)) * 4u + 96u) >> 4u][(((u32(p2)) * 4u + 96u) >> 2u) & 3u];
      let v111 = v105 * v110;
      let v112 = p4 + v111;
      continuing {
        let v113 = p2 - 1i;
        p1 = v106;
        p2 = v113;
        p3 = v109;
        p4 = v112;
      }
    }
    let v114 = ip[1][1];
    let v115 = (v114 == 5u);
    if v115 {
      let v116 = ip[0][3];
      let v117 = v116 + v98;
      let v118 = ip[1][0];
      let v119 = p3 * 8u;
      let v120 = v119 >> 2u;
      let v121 = IA[(v120 * 4u) >> 2u];
      let v122 = v119 + 4u;
      let v123 = v122 >> 2u;
      let v124 = IA[(v123 * 4u) >> 2u];
      let v125 = p4 * 8u;
      let v126 = v125 >> 2u;
      let v127 = IB[(v126 * 4u) >> 2u];
      let v128 = v125 + 4u;
      let v129 = v128 >> 2u;
      let v130 = IB[(v129 * 4u) >> 2u];
      loop {
        switch v118 {
          case 0u: {
            let v131 = v121 + v127;
            let v132 = v124 + v130;
            let v133 = (v131 < v121);
            if v133 {
              p24 = 1u;
            } else {
              p24 = 0u;
            }
            let v134 = v132 + p24;
            p25 = v131;
            p26 = v134;
            p27 = true;
          }
          case 1u: {
            let v135 = ~v127;
            let v136 = v135 + 1u;
            let v137 = ~v130;
            let v138 = (v136 == 0u);
            if v138 {
              p22 = 1u;
            } else {
              p22 = 0u;
            }
            let v139 = v137 + p22;
            let v140 = v121 + v136;
            let v141 = v124 + v139;
            let v142 = (v140 < v121);
            if v142 {
              p23 = 1u;
            } else {
              p23 = 0u;
            }
            let v143 = v141 + p23;
            p25 = v140;
            p26 = v143;
            p27 = true;
          }
          case 2u: {
            let v144 = v121 & 65535u;
            let v145 = v121 >> 16u;
            let v146 = v127 & 65535u;
            let v147 = v127 >> 16u;
            let v148 = v144 * v146;
            let v149 = v144 * v147;
            let v150 = v145 * v146;
            let v151 = v145 * v147;
            let v152 = v148 >> 16u;
            let v153 = v149 & 65535u;
            let v154 = v152 + v153;
            let v155 = v150 & 65535u;
            let v156 = v154 + v155;
            let v157 = v148 & 65535u;
            let v158 = v156 << 16u;
            let v159 = v157 | v158;
            let v160 = v149 >> 16u;
            let v161 = v151 + v160;
            let v162 = v150 >> 16u;
            let v163 = v161 + v162;
            let v164 = v156 >> 16u;
            let v165 = v163 + v164;
            let v166 = v121 * v130;
            let v167 = v124 * v127;
            let v168 = v166 + v167;
            let v169 = v165 + v168;
            p25 = v159;
            p26 = v169;
            p27 = true;
          }
          case 6u: {
            loop {
              let v170 = v130 & 2147483648u;
              let v171 = (v170 != 0u);
              let v172 = v124 & 2147483648u;
              let v173 = (v172 != 0u);
              let v174 = (v171 != v173);
              if v174 {
                p19 = v171;
                break;
              }
              let v175 = (v130 < v124);
              if v175 {
                p18 = v175;
              } else {
                let v176 = (v130 == v124);
                if v176 {
                  let v177 = (v127 < v121);
                  p17 = v177;
                } else {
                  p17 = v176;
                }
                p18 = p17;
              }
              p19 = p18;
              break;
            }
            if p19 {
              p20 = v127;
              p21 = v130;
            } else {
              p20 = v121;
              p21 = v124;
            }
            p25 = p20;
            p26 = p21;
            p27 = true;
          }
          case 7u: {
            loop {
              let v178 = v124 & 2147483648u;
              let v179 = (v178 != 0u);
              let v180 = v130 & 2147483648u;
              let v181 = (v180 != 0u);
              let v182 = (v179 != v181);
              if v182 {
                p14 = v179;
                break;
              }
              let v183 = (v124 < v130);
              if v183 {
                p13 = v183;
              } else {
                let v184 = (v124 == v130);
                if v184 {
                  let v185 = (v121 < v127);
                  p12 = v185;
                } else {
                  p12 = v184;
                }
                p13 = p12;
              }
              p14 = p13;
              break;
            }
            if p14 {
              p15 = v127;
              p16 = v130;
            } else {
              p15 = v121;
              p16 = v124;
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
        let v186 = v127 | v130;
        let v187 = (v186 == 0u);
        let v188 = (v127 == 4294967295u);
        if v188 {
          let v189 = (v130 == 4294967295u);
          p28 = v189;
        } else {
          p28 = v188;
        }
        let v190 = (v118 != 5u);
        if v190 {
          let v191 = (v118 != 4u);
          p29 = v191;
        } else {
          p29 = v190;
        }
        if p29 {
          let v192 = (v118 != 3u);
          p30 = v192;
        } else {
          p30 = p29;
        }
        if p30 {
          p87 = 0u;
          p88 = 0u;
          break;
        }
        if v187 {
          p87 = 0u;
          p88 = 0u;
          break;
        }
        let v193 = (v118 == 3u);
        if v193 {
          if p28 {
            let v194 = ~v121;
            let v195 = v194 + 1u;
            let v196 = ~v124;
            let v197 = (v195 == 0u);
            if v197 {
              p86 = 1u;
            } else {
              p86 = 0u;
            }
            let v198 = v196 + p86;
            p87 = v195;
            p88 = v198;
            break;
          }
          let v199 = v124 & 2147483648u;
          let v200 = (v199 != 0u);
          if v200 {
            let v201 = ~v121;
            let v202 = v201 + 1u;
            let v203 = ~v124;
            let v204 = (v202 == 0u);
            if v204 {
              p58 = 1u;
            } else {
              p58 = 0u;
            }
            let v205 = v203 + p58;
            p59 = v202;
            p60 = v205;
          } else {
            p59 = v121;
            p60 = v124;
          }
          let v206 = v130 & 2147483648u;
          let v207 = (v206 != 0u);
          if v207 {
            let v208 = ~v127;
            let v209 = v208 + 1u;
            let v210 = ~v130;
            let v211 = (v209 == 0u);
            if v211 {
              p61 = 1u;
            } else {
              p61 = 0u;
            }
            let v212 = v210 + p61;
            p62 = v209;
            p63 = v212;
          } else {
            p62 = v127;
            p63 = v130;
          }
          loop {
            let v213 = (p60 == 0u);
            if v213 {
              let v214 = (p63 == 0u);
              p64 = v214;
            } else {
              p64 = v213;
            }
            if p64 {
              let v215 = p59 / p62;
              p81 = v215;
              p82 = 0u;
              break;
            }
            p65 = 63i;
            p66 = 0u;
            p67 = 0u;
            p68 = 0u;
            p69 = 0u;
            loop {
              let v216 = (p65 >= 0i);
              if !(v216) {
                break;
              }
              let v217 = p69 << 1u;
              let v218 = p68 >> 31u;
              let v219 = v217 | v218;
              let v220 = p68 << 1u;
              let v221 = (p65 >= 32i);
              if v221 {
                let v222 = p65 - 32i;
                let v223 = u32(v222);
                let v224 = v223 & 31u;
                let v225 = p60 >> v224;
                let v226 = v225 & 1u;
                p70 = v226;
              } else {
                let v227 = u32(p65);
                let v228 = v227 & 31u;
                let v229 = p59 >> v228;
                let v230 = v229 & 1u;
                p70 = v230;
              }
              let v231 = v220 | p70;
              let v232 = (v219 < p63);
              if v232 {
                p72 = v232;
              } else {
                let v233 = (v219 == p63);
                if v233 {
                  let v234 = (v231 < p62);
                  p71 = v234;
                } else {
                  p71 = v233;
                }
                p72 = p71;
              }
              let v235 = !p72;
              if v235 {
                let v236 = ~p62;
                let v237 = v236 + 1u;
                let v238 = ~p63;
                let v239 = (v237 == 0u);
                if v239 {
                  p73 = 1u;
                } else {
                  p73 = 0u;
                }
                let v240 = v238 + p73;
                let v241 = v231 + v237;
                let v242 = v219 + v240;
                let v243 = (v241 < v231);
                if v243 {
                  p74 = 1u;
                } else {
                  p74 = 0u;
                }
                let v244 = v242 + p74;
                if v221 {
                  let v245 = p65 - 32i;
                  let v246 = u32(v245);
                  let v247 = v246 & 31u;
                  let v248 = 1u << v247;
                  let v249 = p67 | v248;
                  p75 = p66;
                  p76 = v249;
                } else {
                  let v250 = u32(p65);
                  let v251 = v250 & 31u;
                  let v252 = 1u << v251;
                  let v253 = p66 | v252;
                  p75 = v253;
                  p76 = p67;
                }
                p77 = p75;
                p78 = p76;
                p79 = v241;
                p80 = v244;
              } else {
                p77 = p66;
                p78 = p67;
                p79 = v231;
                p80 = v219;
              }
              continuing {
                let v254 = p65 - 1i;
                p65 = v254;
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
          let v255 = (v200 != v207);
          if v255 {
            let v256 = ~p81;
            let v257 = v256 + 1u;
            let v258 = ~p82;
            let v259 = (v257 == 0u);
            if v259 {
              p83 = 1u;
            } else {
              p83 = 0u;
            }
            let v260 = v258 + p83;
            p84 = v257;
            p85 = v260;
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
        let v261 = v124 & 2147483648u;
        let v262 = (v261 != 0u);
        if v262 {
          let v263 = ~v121;
          let v264 = v263 + 1u;
          let v265 = ~v124;
          let v266 = (v264 == 0u);
          if v266 {
            p31 = 1u;
          } else {
            p31 = 0u;
          }
          let v267 = v265 + p31;
          p32 = v264;
          p33 = v267;
        } else {
          p32 = v121;
          p33 = v124;
        }
        let v268 = v130 & 2147483648u;
        let v269 = (v268 != 0u);
        if v269 {
          let v270 = ~v127;
          let v271 = v270 + 1u;
          let v272 = ~v130;
          let v273 = (v271 == 0u);
          if v273 {
            p34 = 1u;
          } else {
            p34 = 0u;
          }
          let v274 = v272 + p34;
          p35 = v271;
          p36 = v274;
        } else {
          p35 = v127;
          p36 = v130;
        }
        loop {
          let v275 = (p33 == 0u);
          if v275 {
            let v276 = (p36 == 0u);
            p37 = v276;
          } else {
            p37 = v275;
          }
          if p37 {
            let v277 = p32 % p35;
            p48 = v277;
            p49 = 0u;
            break;
          }
          p38 = 63i;
          p39 = 0u;
          p40 = 0u;
          loop {
            let v278 = (p38 >= 0i);
            if !(v278) {
              break;
            }
            let v279 = p40 << 1u;
            let v280 = p39 >> 31u;
            let v281 = v279 | v280;
            let v282 = p39 << 1u;
            let v283 = (p38 >= 32i);
            if v283 {
              let v284 = p38 - 32i;
              let v285 = u32(v284);
              let v286 = v285 & 31u;
              let v287 = p33 >> v286;
              let v288 = v287 & 1u;
              p41 = v288;
            } else {
              let v289 = u32(p38);
              let v290 = v289 & 31u;
              let v291 = p32 >> v290;
              let v292 = v291 & 1u;
              p41 = v292;
            }
            let v293 = v282 | p41;
            let v294 = (v281 < p36);
            if v294 {
              p43 = v294;
            } else {
              let v295 = (v281 == p36);
              if v295 {
                let v296 = (v293 < p35);
                p42 = v296;
              } else {
                p42 = v295;
              }
              p43 = p42;
            }
            let v297 = !p43;
            if v297 {
              let v298 = ~p35;
              let v299 = v298 + 1u;
              let v300 = ~p36;
              let v301 = (v299 == 0u);
              if v301 {
                p44 = 1u;
              } else {
                p44 = 0u;
              }
              let v302 = v300 + p44;
              let v303 = v293 + v299;
              let v304 = v281 + v302;
              let v305 = (v303 < v293);
              if v305 {
                p45 = 1u;
              } else {
                p45 = 0u;
              }
              let v306 = v304 + p45;
              p46 = v303;
              p47 = v306;
            } else {
              p46 = v293;
              p47 = v281;
            }
            continuing {
              let v307 = p38 - 1i;
              p38 = v307;
              p39 = p46;
              p40 = p47;
            }
          }
          p48 = p39;
          p49 = p40;
          break;
        }
        if v262 {
          let v308 = ~p48;
          let v309 = v308 + 1u;
          let v310 = ~p49;
          let v311 = (v309 == 0u);
          if v311 {
            p50 = 1u;
          } else {
            p50 = 0u;
          }
          let v312 = v310 + p50;
          p51 = v309;
          p52 = v312;
        } else {
          p51 = p48;
          p52 = p49;
        }
        let v313 = (v118 == 4u);
        if v313 {
          let v314 = p51 | p52;
          let v315 = (v314 != 0u);
          p53 = v315;
        } else {
          p53 = v313;
        }
        if p53 {
          let v316 = (v262 != v269);
          p54 = v316;
        } else {
          p54 = p53;
        }
        if p54 {
          let v317 = p51 + v127;
          let v318 = p52 + v130;
          let v319 = (v317 < p51);
          if v319 {
            p55 = 1u;
          } else {
            p55 = 0u;
          }
          let v320 = v318 + p55;
          p56 = v317;
          p57 = v320;
        } else {
          p56 = p51;
          p57 = p52;
        }
        p87 = p56;
        p88 = p57;
        break;
      }
      let v321 = v117 * 8u;
      let v322 = v321 >> 2u;
      IO[(v322 * 4u) >> 2u] = p87;
      let v323 = v321 + 4u;
      let v324 = v323 >> 2u;
      IO[(v324 * 4u) >> 2u] = p88;
    } else {
      let v325 = ip[0][3];
      let v326 = v325 + v98;
      let v327 = v326 * 4u;
      let v328 = v327 >> 2u;
      let v329 = ip[1][0];
      let v330 = p3 * 4u;
      let v331 = v330 >> 2u;
      let v332 = IA[(v331 * 4u) >> 2u];
      let v333 = p4 * 4u;
      let v334 = v333 >> 2u;
      let v335 = IB[(v334 * 4u) >> 2u];
      loop {
        let v336 = i32(v332);
        let v337 = i32(v335);
        switch v329 {
          case 0u: {
            let v338 = v332 + v335;
            p9 = v338;
            p10 = true;
          }
          case 1u: {
            let v339 = v332 - v335;
            p9 = v339;
            p10 = true;
          }
          case 2u: {
            let v340 = v332 * v335;
            p9 = v340;
            p10 = true;
          }
          case 3u: {
            let v341 = (v337 == 0i);
            if v341 {
              p9 = 0u;
              p10 = true;
              break;
            }
            let v342 = (v337 == -1i);
            if v342 {
              let v343 = 0u - v332;
              p9 = v343;
              p10 = true;
              break;
            }
            let v344 = v336 / v337;
            let v345 = u32(v344);
            p9 = v345;
            p10 = true;
          }
          case 4u: {
            let v346 = (v337 == 0i);
            if v346 {
              p6 = v346;
            } else {
              let v347 = (v337 == -1i);
              p6 = v347;
            }
            if p6 {
              p9 = 0u;
              p10 = true;
              break;
            }
            let v348 = v336 / v337;
            let v349 = v348 * v337;
            let v350 = v336 - v349;
            let v351 = (v350 != 0i);
            if v351 {
              let v352 = (v350 < 0i);
              let v353 = (v337 < 0i);
              let v354 = (v352 != v353);
              p7 = v354;
            } else {
              p7 = v351;
            }
            if p7 {
              let v355 = v350 + v337;
              p8 = v355;
            } else {
              p8 = v350;
            }
            let v356 = u32(p8);
            p9 = v356;
            p10 = true;
          }
          case 5u: {
            let v357 = (v337 == 0i);
            if v357 {
              p5 = v357;
            } else {
              let v358 = (v337 == -1i);
              p5 = v358;
            }
            if p5 {
              p9 = 0u;
              p10 = true;
              break;
            }
            let v359 = v336 / v337;
            let v360 = v359 * v337;
            let v361 = v336 - v360;
            let v362 = u32(v361);
            p9 = v362;
            p10 = true;
          }
          case 6u: {
            let v363 = min(v336, v337);
            let v364 = u32(v363);
            p9 = v364;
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
        let v365 = max(v336, v337);
        let v366 = u32(v365);
        p11 = v366;
        break;
      }
      IO[(v328 * 4u) >> 2u] = p11;
    }
    break;
  }
  return;
}
