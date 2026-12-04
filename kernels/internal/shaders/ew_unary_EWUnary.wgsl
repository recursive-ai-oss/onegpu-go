@group(0) @binding(2) var<uniform> up: array<vec4<u32>, 2>;
@group(0) @binding(0) var<storage, read_write> UX: array<u32>;
@group(0) @binding(1) var<storage, read_write> UY: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn EWUnary(@builtin(workgroup_id) a_EWUnary_gid: vec3<u32>, @builtin(local_invocation_id) a_EWUnary_tid: vec3<u32>) {
  var p1: bool;
  var p2: bool;
  var p3: u32;
  var p4: u32;
  var p5: f32;
  var p6: u32;
  var p7: u32;
  var p8: bool;
  var p9: bool;
  var p10: bool;
  var p11: u32;
  var p12: u32;
  var p13: f32;
  var p14: f32;
  var p15: f32;
  var p16: bool;
  var p17: f32;
  var p18: f32;
  var p19: f32;
  var p20: f32;
  var p21: u32;
  var p22: f32;
  var p23: f32;
  var p24: f32;
  var p25: f32;
  var p26: bool;
  var p27: f32;
  var p28: f32;
  var p29: f32;
  var p30: u32;
  var p31: f32;
  var p32: f32;
  var p33: f32;
  var p34: f32;
  var p35: bool;
  var p36: f32;
  var p37: f32;
  var p38: f32;
  var p39: bool;
  var p40: f32;
  var p41: bool;
  var p42: u32;
  var p43: bool;
  var p44: bool;
  var p45: u32;
  var p46: bool;
  var p47: bool;
  var p48: u32;
  var p49: u32;
  var p50: u32;
  var p51: u32;
  var p52: u32;
  var p53: f32;
  var p54: u32;
  var v57: bool;
  var v335: u32;
  let v54 = a_EWUnary_gid;
  let v55 = a_EWUnary_tid;
  loop {
    let v56 = up[1][2];
    loop {
      v57 = (v56 == 1u);
      if v57 {
        p1 = v57;
      } else {
        let v58 = (v56 == 2u);
        p1 = v58;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v59 = (v56 == 6u);
      if v59 {
        p2 = v59;
      } else {
        let v60 = (v56 == 7u);
        p2 = v60;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v61 = (v56 == 5u);
      if v61 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v62 = 4u / p3;
    let v63 = up[1][3];
    let v64 = v54[1];
    let v65 = v64 * v63;
    let v66 = v54[0];
    let v67 = v65 + v66;
    let v68 = v67 * 256u;
    let v69 = v55[0];
    let v70 = v68 + v69;
    let v71 = up[0][2];
    let v72 = v71 / v62;
    let v73 = v70 + v72;
    let v74 = v73 * v62;
    let v75 = up[0][0];
    let v76 = v71 + v75;
    let v77 = (v74 >= v76);
    if v77 {
      break;
    }
    let v78 = (v62 > 1u);
    if v78 {
      let v79 = v73 * 4u;
      let v80 = v79 >> 2u;
      let v81 = UY[(v80 * 4u) >> 2u];
      p4 = v81;
    } else {
      p4 = 0u;
    }
    p5 = f32();
    p6 = p4;
    p7 = 0u;
    loop {
      let v82 = (p7 < v62);
      if !(v82) {
        break;
      }
      let v83 = v74 + p7;
      let v84 = i32(v83);
      let v85 = i32(v71);
      let v86 = v84 - v85;
      let v87 = (v86 < 0i);
      if v87 {
        p8 = v87;
      } else {
        let v88 = i32(v75);
        let v89 = (v86 >= v88);
        p8 = v89;
      }
      if p8 {
        p53 = p5;
        p54 = p6;
        continue;
      }
      let v90 = up[0][1];
      let v91 = u32(v86);
      let v92 = v90 + v91;
      loop {
        if v57 {
          p9 = v57;
        } else {
          let v93 = (v56 == 2u);
          p9 = v93;
        }
        if p9 {
          p11 = 2u;
          break;
        }
        let v94 = (v56 == 6u);
        if v94 {
          p10 = v94;
        } else {
          let v95 = (v56 == 7u);
          p10 = v95;
        }
        if p10 {
          p11 = 1u;
          break;
        }
        let v96 = (v56 == 5u);
        if v96 {
          p11 = 8u;
          break;
        }
        p11 = 4u;
        break;
      }
      loop {
        let v97 = (p11 == 4u);
        if v97 {
          let v98 = v92 * 4u;
          let v99 = v98 >> 2u;
          let v100 = UX[(v99 * 4u) >> 2u];
          p12 = v100;
          break;
        }
        let v101 = (p11 == 2u);
        if v101 {
          let v102 = v92 >> 1u;
          let v103 = v102 * 4u;
          let v104 = v103 >> 2u;
          let v105 = UX[(v104 * 4u) >> 2u];
          let v106 = v92 & 1u;
          let v107 = v106 * 16u;
          let v108 = v107 & 31u;
          let v109 = v105 >> v108;
          let v110 = v109 & 65535u;
          p12 = v110;
          break;
        }
        let v111 = v92 >> 2u;
        let v112 = v111 * 4u;
        let v113 = v112 >> 2u;
        let v114 = UX[(v113 * 4u) >> 2u];
        let v115 = v92 & 3u;
        let v116 = v115 * 8u;
        let v117 = v116 & 31u;
        let v118 = v114 >> v117;
        let v119 = v118 & 255u;
        p12 = v119;
        break;
      }
      loop {
        if v57 {
          loop {
            let v120 = p12 & 32768u;
            let v121 = v120 << 16u;
            let v122 = p12 >> 10u;
            let v123 = v122 & 31u;
            let v124 = p12 & 1023u;
            let v125 = (v123 == 31u);
            if v125 {
              let v126 = v121 | 2139095040u;
              let v127 = v124 << 13u;
              let v128 = v126 | v127;
              let v129 = bitcast<f32>(v128);
              p13 = v129;
              break;
            }
            let v130 = (v123 == 0u);
            if v130 {
              let v131 = (v124 == 0u);
              if v131 {
                let v132 = bitcast<f32>(v121);
                p13 = v132;
                break;
              }
              let v133 = f32(v124);
              let v134 = v133 * 5.9604645E-8f;
              let v135 = bitcast<u32>(v134);
              let v136 = v135 | v121;
              let v137 = bitcast<f32>(v136);
              p13 = v137;
              break;
            }
            let v138 = v123 + 112u;
            let v139 = v138 << 23u;
            let v140 = v121 | v139;
            let v141 = v124 << 13u;
            let v142 = v140 | v141;
            let v143 = bitcast<f32>(v142);
            p13 = v143;
            break;
          }
          p14 = p13;
          break;
        }
        let v144 = (v56 == 2u);
        if v144 {
          let v145 = p12 << 16u;
          let v146 = bitcast<f32>(v145);
          p14 = v146;
          break;
        }
        let v147 = bitcast<f32>(p12);
        p14 = v147;
        break;
      }
      let v148 = up[0][3];
      let v149 = bitcast<f32>(up[1][0]);
      let v150 = bitcast<f32>(up[1][1]);
      loop {
        switch v148 {
          case 1u: {
            let v151 = bitcast<u32>(p14);
            let v152 = v151 ^ 2147483648u;
            let v153 = bitcast<f32>(v152);
            p38 = v153;
            p39 = true;
          }
          case 2u: {
            let v154 = bitcast<u32>(p14);
            let v155 = v154 & 2147483647u;
            let v156 = bitcast<f32>(v155);
            p38 = v156;
            p39 = true;
          }
          case 3u: {
            let v157 = sqrt(p14);
            p38 = v157;
            p39 = true;
          }
          case 4u: {
            let v158 = 1.0f / p14;
            p38 = v158;
            p39 = true;
          }
          case 5u: {
            let v159 = exp(p14);
            p38 = v159;
            p39 = true;
          }
          case 6u: {
            let v160 = log(p14);
            p38 = v160;
            p39 = true;
          }
          case 7u: {
            let v161 = abs(p14);
            let v162 = min(v161, 20.0f);
            let v163 = -2.0f * v162;
            let v164 = exp(v163);
            let v165 = 1.0f - v164;
            let v166 = 1.0f + v164;
            let v167 = v165 / v166;
            let v168 = (p14 < 0.0f);
            if v168 {
              let v169 = -v167;
              p37 = v169;
            } else {
              let v170 = bitcast<u32>(p14);
              let v171 = v170 & 2139095040u;
              let v172 = (v171 == 2139095040u);
              if v172 {
                let v173 = v170 & 8388607u;
                let v174 = (v173 != 0u);
                p35 = v174;
              } else {
                p35 = v172;
              }
              if p35 {
                p36 = p14;
              } else {
                p36 = v167;
              }
              p37 = p36;
            }
            p38 = p37;
            p39 = true;
          }
          case 8u: {
            loop {
              let v175 = abs(p14);
              let v176 = (v175 >= 3.9f);
              if v176 {
                let v177 = (p14 < 0.0f);
                if v177 {
                  p33 = -1.0f;
                } else {
                  p33 = 1.0f;
                }
                p34 = p33;
                break;
              }
              let v178 = v175 * v175;
              p28 = v175;
              p29 = v175;
              p30 = 0u;
              loop {
                let v179 = (p30 < 80u);
                if !(v179) {
                  p31 = p29;
                  break;
                }
                let v180 = 2.0f * v178;
                let v181 = p28 * v180;
                let v182 = 2u * p30;
                let v183 = v182 + 3u;
                let v184 = f32(v183);
                let v185 = v181 / v184;
                let v186 = p29 + v185;
                let v187 = v186 * 1E-8f;
                let v188 = (v185 < v187);
                if v188 {
                  p31 = v186;
                  break;
                }
                continuing {
                  let v189 = p30 + 1u;
                  p28 = v185;
                  p29 = v186;
                  p30 = v189;
                }
              }
              let v190 = -v178;
              let v191 = exp(v190);
              let v192 = 1.1283792f * v191;
              let v193 = v192 * p31;
              let v194 = (p14 < 0.0f);
              if v194 {
                let v195 = -v193;
                p32 = v195;
              } else {
                p32 = v193;
              }
              p34 = p32;
              break;
            }
            p38 = p34;
            p39 = true;
          }
          case 9u: {
            let v196 = -p14;
            let v197 = exp(v196);
            let v198 = 1.0f + v197;
            let v199 = 1.0f / v198;
            p38 = v199;
            p39 = true;
          }
          case 10u: {
            let v200 = bitcast<u32>(p14);
            let v201 = v200 & 2139095040u;
            let v202 = (v201 == 2139095040u);
            if v202 {
              let v203 = v200 & 8388607u;
              let v204 = (v203 != 0u);
              p26 = v204;
            } else {
              p26 = v202;
            }
            if p26 {
              p27 = p14;
            } else {
              let v205 = max(p14, 0.0f);
              p27 = v205;
            }
            p38 = p27;
            p39 = true;
          }
          case 11u: {
            let v206 = p14 * 0.70710677f;
            loop {
              let v207 = abs(v206);
              let v208 = (v207 >= 3.9f);
              if v208 {
                let v209 = (v206 < 0.0f);
                if v209 {
                  p24 = -1.0f;
                } else {
                  p24 = 1.0f;
                }
                p25 = p24;
                break;
              }
              let v210 = v207 * v207;
              p19 = v207;
              p20 = v207;
              p21 = 0u;
              loop {
                let v211 = (p21 < 80u);
                if !(v211) {
                  p22 = p20;
                  break;
                }
                let v212 = 2.0f * v210;
                let v213 = p19 * v212;
                let v214 = 2u * p21;
                let v215 = v214 + 3u;
                let v216 = f32(v215);
                let v217 = v213 / v216;
                let v218 = p20 + v217;
                let v219 = v218 * 1E-8f;
                let v220 = (v217 < v219);
                if v220 {
                  p22 = v218;
                  break;
                }
                continuing {
                  let v221 = p21 + 1u;
                  p19 = v217;
                  p20 = v218;
                  p21 = v221;
                }
              }
              let v222 = -v210;
              let v223 = exp(v222);
              let v224 = 1.1283792f * v223;
              let v225 = v224 * p22;
              let v226 = (v206 < 0.0f);
              if v226 {
                let v227 = -v225;
                p23 = v227;
              } else {
                p23 = v225;
              }
              p25 = p23;
              break;
            }
            let v228 = 1.0f + p25;
            let v229 = p14 * 0.5f;
            let v230 = v229 * v228;
            p38 = v230;
            p39 = true;
          }
          case 12u: {
            let v231 = p14 * p14;
            let v232 = v231 * p14;
            let v233 = 0.044715f * v232;
            let v234 = p14 + v233;
            let v235 = 0.7978846f * v234;
            let v236 = abs(v235);
            let v237 = min(v236, 20.0f);
            let v238 = -2.0f * v237;
            let v239 = exp(v238);
            let v240 = 1.0f - v239;
            let v241 = 1.0f + v239;
            let v242 = v240 / v241;
            let v243 = (v235 < 0.0f);
            if v243 {
              let v244 = -v242;
              p18 = v244;
            } else {
              let v245 = bitcast<u32>(v235);
              let v246 = v245 & 2139095040u;
              let v247 = (v246 == 2139095040u);
              if v247 {
                let v248 = v245 & 8388607u;
                let v249 = (v248 != 0u);
                p16 = v249;
              } else {
                p16 = v247;
              }
              if p16 {
                p17 = v235;
              } else {
                p17 = v242;
              }
              p18 = p17;
            }
            let v250 = 1.0f + p18;
            let v251 = 0.5f * p14;
            let v252 = v251 * v250;
            p38 = v252;
            p39 = true;
          }
          case 13u: {
            let v253 = -p14;
            let v254 = exp(v253);
            let v255 = 1.0f + v254;
            let v256 = p14 / v255;
            p38 = v256;
            p39 = true;
          }
          case 14u: {
            let v257 = v149 * p14;
            let v258 = v257 + v150;
            let v259 = min(1.0f, v258);
            let v260 = max(0.0f, v259);
            p38 = v260;
            p39 = true;
          }
          case 15u: {
            let v261 = p14 / 6.0f;
            let v262 = v261 + 0.5f;
            let v263 = min(1.0f, v262);
            let v264 = max(0.0f, v263);
            let v265 = p14 * v264;
            p38 = v265;
            p39 = true;
          }
          case 16u: {
            let v266 = max(p14, v149);
            let v267 = min(v266, v150);
            p38 = v267;
            p39 = true;
          }
          case 17u: {
            let v268 = (p14 >= 0.0f);
            if v268 {
              p15 = p14;
            } else {
              let v269 = v149 * p14;
              p15 = v269;
            }
            p38 = p15;
            p39 = true;
          }
          default: {
            p38 = p5;
            p39 = false;
          }
        }
        if p39 {
          p40 = p38;
          break;
        }
        p40 = p14;
        break;
      }
      loop {
        if v57 {
          loop {
            let v270 = bitcast<u32>(p40);
            let v271 = v270 >> 16u;
            let v272 = v271 & 32768u;
            let v273 = v270 & 2147483647u;
            let v274 = (v273 > 2139095040u);
            if v274 {
              let v275 = v272 | 32256u;
              p49 = v275;
              break;
            }
            let v276 = (v273 >= 1199566848u);
            if v276 {
              let v277 = v272 | 31744u;
              p49 = v277;
              break;
            }
            let v278 = (v273 < 855638017u);
            if v278 {
              p49 = v272;
              break;
            }
            let v279 = v273 >> 23u;
            let v280 = (v279 < 113u);
            if v280 {
              let v281 = v273 & 8388607u;
              let v282 = v281 | 8388608u;
              let v283 = 126u - v279;
              let v284 = v283 & 31u;
              let v285 = v282 >> v284;
              let v286 = 1u << v284;
              let v287 = v286 - 1u;
              let v288 = v282 & v287;
              let v289 = v283 - 1u;
              let v290 = v289 & 31u;
              let v291 = 1u << v290;
              let v292 = (v288 > v291);
              if v292 {
                p47 = v292;
              } else {
                let v293 = (v288 == v291);
                if v293 {
                  let v294 = v285 & 1u;
                  let v295 = (v294 != 0u);
                  p46 = v295;
                } else {
                  p46 = v293;
                }
                p47 = p46;
              }
              if p47 {
                let v296 = v285 + 1u;
                p48 = v296;
              } else {
                p48 = v285;
              }
              let v297 = v272 | p48;
              p49 = v297;
              break;
            }
            let v298 = v273 & 8388607u;
            let v299 = v279 - 112u;
            let v300 = v299 << 10u;
            let v301 = v298 >> 13u;
            let v302 = v300 | v301;
            let v303 = v298 & 8191u;
            let v304 = (v303 > 4096u);
            if v304 {
              p44 = v304;
            } else {
              let v305 = (v303 == 4096u);
              if v305 {
                let v306 = v302 & 1u;
                let v307 = (v306 != 0u);
                p43 = v307;
              } else {
                p43 = v305;
              }
              p44 = p43;
            }
            if p44 {
              let v308 = v302 + 1u;
              p45 = v308;
            } else {
              p45 = v302;
            }
            let v309 = v272 | p45;
            p49 = v309;
            break;
          }
          p50 = p49;
          break;
        }
        let v310 = (v56 == 2u);
        if v310 {
          loop {
            let v311 = bitcast<u32>(p40);
            let v312 = v311 & 2139095040u;
            let v313 = (v312 == 2139095040u);
            if v313 {
              let v314 = v311 & 8388607u;
              let v315 = (v314 != 0u);
              p41 = v315;
            } else {
              p41 = v313;
            }
            if p41 {
              let v316 = v311 >> 16u;
              let v317 = v316 | 64u;
              let v318 = v317 & 65535u;
              p42 = v318;
              break;
            }
            let v319 = v311 + 32767u;
            let v320 = v311 >> 16u;
            let v321 = v320 & 1u;
            let v322 = v319 + v321;
            let v323 = v322 >> 16u;
            p42 = v323;
            break;
          }
          p50 = p42;
          break;
        }
        let v324 = bitcast<u32>(p40);
        p50 = v324;
        break;
      }
      if v78 {
        let v325 = p3 * 8u;
        let v326 = p7 * v325;
        let v327 = (p3 == 2u);
        if v327 {
          p51 = 65535u;
        } else {
          p51 = 255u;
        }
        let v328 = v326 & 31u;
        let v329 = p51 << v328;
        let v330 = ~v329;
        let v331 = p6 & v330;
        let v332 = p50 << v328;
        let v333 = v332 & v329;
        let v334 = v331 | v333;
        p52 = v334;
      } else {
        p52 = p50;
      }
      p53 = p40;
      p54 = p52;
      continuing {
        v335 = p7 + 1u;
        p5 = p53;
        p6 = p54;
        p7 = v335;
      }
    }
    let v336 = v73 * 4u;
    let v337 = v336 >> 2u;
    UY[(v337 * 4u) >> 2u] = p6;
    break;
  }
  return;
}
