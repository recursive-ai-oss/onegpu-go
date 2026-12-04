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
  var p16: f32;
  var p17: f32;
  var p18: f32;
  var p19: u32;
  var p20: f32;
  var p21: f32;
  var p22: f32;
  var p23: f32;
  var p24: bool;
  var p25: f32;
  var p26: f32;
  var p27: f32;
  var p28: u32;
  var p29: f32;
  var p30: f32;
  var p31: f32;
  var p32: f32;
  var p33: bool;
  var p34: f32;
  var p35: f32;
  var p36: f32;
  var p37: bool;
  var p38: f32;
  var p39: bool;
  var p40: u32;
  var p41: bool;
  var p42: bool;
  var p43: u32;
  var p44: bool;
  var p45: bool;
  var p46: u32;
  var p47: u32;
  var p48: u32;
  var p49: u32;
  var p50: u32;
  var p51: f32;
  var p52: u32;
  var v55: bool;
  var v328: u32;
  let v52 = a_EWUnary_gid;
  let v53 = a_EWUnary_tid;
  loop {
    let v54 = up[1][2];
    loop {
      v55 = (v54 == 1u);
      if v55 {
        p1 = v55;
      } else {
        let v56 = (v54 == 2u);
        p1 = v56;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v57 = (v54 == 6u);
      if v57 {
        p2 = v57;
      } else {
        let v58 = (v54 == 7u);
        p2 = v58;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v59 = (v54 == 5u);
      if v59 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v60 = 4u / p3;
    let v61 = up[1][3];
    let v62 = v52[1];
    let v63 = v62 * v61;
    let v64 = v52[0];
    let v65 = v63 + v64;
    let v66 = v65 * 256u;
    let v67 = v53[0];
    let v68 = v66 + v67;
    let v69 = up[0][2];
    let v70 = v69 / v60;
    let v71 = v68 + v70;
    let v72 = v71 * v60;
    let v73 = up[0][0];
    let v74 = v69 + v73;
    let v75 = (v72 >= v74);
    if v75 {
      break;
    }
    let v76 = (v60 > 1u);
    if v76 {
      let v77 = v71 * 4u;
      let v78 = v77 >> 2u;
      let v79 = UY[(v78 * 4u) >> 2u];
      p4 = v79;
    } else {
      p4 = 0u;
    }
    p5 = f32();
    p6 = p4;
    p7 = 0u;
    loop {
      let v80 = (p7 < v60);
      if !(v80) {
        break;
      }
      let v81 = v72 + p7;
      let v82 = i32(v81);
      let v83 = i32(v69);
      let v84 = v82 - v83;
      let v85 = (v84 < 0i);
      if v85 {
        p8 = v85;
      } else {
        let v86 = i32(v73);
        let v87 = (v84 >= v86);
        p8 = v87;
      }
      if p8 {
        p51 = p5;
        p52 = p6;
        continue;
      }
      let v88 = up[0][1];
      let v89 = u32(v84);
      let v90 = v88 + v89;
      loop {
        if v55 {
          p9 = v55;
        } else {
          let v91 = (v54 == 2u);
          p9 = v91;
        }
        if p9 {
          p11 = 2u;
          break;
        }
        let v92 = (v54 == 6u);
        if v92 {
          p10 = v92;
        } else {
          let v93 = (v54 == 7u);
          p10 = v93;
        }
        if p10 {
          p11 = 1u;
          break;
        }
        let v94 = (v54 == 5u);
        if v94 {
          p11 = 8u;
          break;
        }
        p11 = 4u;
        break;
      }
      loop {
        let v95 = (p11 == 4u);
        if v95 {
          let v96 = v90 * 4u;
          let v97 = v96 >> 2u;
          let v98 = UX[(v97 * 4u) >> 2u];
          p12 = v98;
          break;
        }
        let v99 = (p11 == 2u);
        if v99 {
          let v100 = v90 >> 1u;
          let v101 = v100 * 4u;
          let v102 = v101 >> 2u;
          let v103 = UX[(v102 * 4u) >> 2u];
          let v104 = v90 & 1u;
          let v105 = v104 * 16u;
          let v106 = v105 & 31u;
          let v107 = v103 >> v106;
          let v108 = v107 & 65535u;
          p12 = v108;
          break;
        }
        let v109 = v90 >> 2u;
        let v110 = v109 * 4u;
        let v111 = v110 >> 2u;
        let v112 = UX[(v111 * 4u) >> 2u];
        let v113 = v90 & 3u;
        let v114 = v113 * 8u;
        let v115 = v114 & 31u;
        let v116 = v112 >> v115;
        let v117 = v116 & 255u;
        p12 = v117;
        break;
      }
      loop {
        if v55 {
          loop {
            let v118 = p12 & 32768u;
            let v119 = v118 << 16u;
            let v120 = p12 >> 10u;
            let v121 = v120 & 31u;
            let v122 = p12 & 1023u;
            let v123 = (v121 == 31u);
            if v123 {
              let v124 = v119 | 2139095040u;
              let v125 = v122 << 13u;
              let v126 = v124 | v125;
              let v127 = bitcast<f32>(v126);
              p13 = v127;
              break;
            }
            let v128 = (v121 == 0u);
            if v128 {
              let v129 = (v122 == 0u);
              if v129 {
                let v130 = bitcast<f32>(v119);
                p13 = v130;
                break;
              }
              let v131 = f32(v122);
              let v132 = v131 * 5.9604645E-8f;
              let v133 = bitcast<u32>(v132);
              let v134 = v133 | v119;
              let v135 = bitcast<f32>(v134);
              p13 = v135;
              break;
            }
            let v136 = v121 + 112u;
            let v137 = v136 << 23u;
            let v138 = v119 | v137;
            let v139 = v122 << 13u;
            let v140 = v138 | v139;
            let v141 = bitcast<f32>(v140);
            p13 = v141;
            break;
          }
          p14 = p13;
          break;
        }
        let v142 = (v54 == 2u);
        if v142 {
          let v143 = p12 << 16u;
          let v144 = bitcast<f32>(v143);
          p14 = v144;
          break;
        }
        let v145 = bitcast<f32>(p12);
        p14 = v145;
        break;
      }
      let v146 = up[0][3];
      let v147 = bitcast<f32>(up[1][0]);
      let v148 = bitcast<f32>(up[1][1]);
      loop {
        switch v146 {
          case 1u: {
            let v149 = bitcast<u32>(p14);
            let v150 = v149 ^ 2147483648u;
            let v151 = bitcast<f32>(v150);
            p36 = v151;
            p37 = true;
          }
          case 2u: {
            let v152 = bitcast<u32>(p14);
            let v153 = v152 & 2147483647u;
            let v154 = bitcast<f32>(v153);
            p36 = v154;
            p37 = true;
          }
          case 3u: {
            let v155 = sqrt(p14);
            p36 = v155;
            p37 = true;
          }
          case 4u: {
            let v156 = 1.0f / p14;
            p36 = v156;
            p37 = true;
          }
          case 5u: {
            let v157 = exp(p14);
            p36 = v157;
            p37 = true;
          }
          case 6u: {
            let v158 = log(p14);
            p36 = v158;
            p37 = true;
          }
          case 7u: {
            let v159 = abs(p14);
            let v160 = min(v159, 20.0f);
            let v161 = -2.0f * v160;
            let v162 = exp(v161);
            let v163 = 1.0f - v162;
            let v164 = 1.0f + v162;
            let v165 = v163 / v164;
            let v166 = (p14 < 0.0f);
            if v166 {
              let v167 = -v165;
              p35 = v167;
            } else {
              let v168 = bitcast<u32>(p14);
              let v169 = v168 & 2139095040u;
              let v170 = (v169 == 2139095040u);
              if v170 {
                let v171 = v168 & 8388607u;
                let v172 = (v171 != 0u);
                p33 = v172;
              } else {
                p33 = v170;
              }
              if p33 {
                p34 = p14;
              } else {
                p34 = v165;
              }
              p35 = p34;
            }
            p36 = p35;
            p37 = true;
          }
          case 8u: {
            loop {
              let v173 = abs(p14);
              let v174 = (v173 >= 3.9f);
              if v174 {
                let v175 = (p14 < 0.0f);
                if v175 {
                  p31 = -1.0f;
                } else {
                  p31 = 1.0f;
                }
                p32 = p31;
                break;
              }
              let v176 = v173 * v173;
              p26 = v173;
              p27 = v173;
              p28 = 0u;
              loop {
                let v177 = (p28 < 80u);
                if !(v177) {
                  p29 = p27;
                  break;
                }
                let v178 = 2.0f * v176;
                let v179 = p26 * v178;
                let v180 = 2u * p28;
                let v181 = v180 + 3u;
                let v182 = f32(v181);
                let v183 = v179 / v182;
                let v184 = p27 + v183;
                let v185 = v184 * 1E-8f;
                let v186 = (v183 < v185);
                if v186 {
                  p29 = v184;
                  break;
                }
                continuing {
                  let v187 = p28 + 1u;
                  p26 = v183;
                  p27 = v184;
                  p28 = v187;
                }
              }
              let v188 = -v176;
              let v189 = exp(v188);
              let v190 = 1.1283792f * v189;
              let v191 = v190 * p29;
              let v192 = (p14 < 0.0f);
              if v192 {
                let v193 = -v191;
                p30 = v193;
              } else {
                p30 = v191;
              }
              p32 = p30;
              break;
            }
            p36 = p32;
            p37 = true;
          }
          case 9u: {
            let v194 = -p14;
            let v195 = exp(v194);
            let v196 = 1.0f + v195;
            let v197 = 1.0f / v196;
            p36 = v197;
            p37 = true;
          }
          case 10u: {
            let v198 = bitcast<u32>(p14);
            let v199 = v198 & 2139095040u;
            let v200 = (v199 == 2139095040u);
            if v200 {
              let v201 = v198 & 8388607u;
              let v202 = (v201 != 0u);
              p24 = v202;
            } else {
              p24 = v200;
            }
            if p24 {
              p25 = p14;
            } else {
              let v203 = max(p14, 0.0f);
              p25 = v203;
            }
            p36 = p25;
            p37 = true;
          }
          case 11u: {
            let v204 = p14 * 0.5f;
            let v205 = p14 * 0.70710677f;
            loop {
              let v206 = abs(v205);
              let v207 = (v206 >= 3.9f);
              if v207 {
                let v208 = (v205 < 0.0f);
                if v208 {
                  p22 = -1.0f;
                } else {
                  p22 = 1.0f;
                }
                p23 = p22;
                break;
              }
              let v209 = v206 * v206;
              p17 = v206;
              p18 = v206;
              p19 = 0u;
              loop {
                let v210 = (p19 < 80u);
                if !(v210) {
                  p20 = p18;
                  break;
                }
                let v211 = 2.0f * v209;
                let v212 = p17 * v211;
                let v213 = 2u * p19;
                let v214 = v213 + 3u;
                let v215 = f32(v214);
                let v216 = v212 / v215;
                let v217 = p18 + v216;
                let v218 = v217 * 1E-8f;
                let v219 = (v216 < v218);
                if v219 {
                  p20 = v217;
                  break;
                }
                continuing {
                  let v220 = p19 + 1u;
                  p17 = v216;
                  p18 = v217;
                  p19 = v220;
                }
              }
              let v221 = -v209;
              let v222 = exp(v221);
              let v223 = 1.1283792f * v222;
              let v224 = v223 * p20;
              let v225 = (v205 < 0.0f);
              if v225 {
                let v226 = -v224;
                p21 = v226;
              } else {
                p21 = v224;
              }
              p23 = p21;
              break;
            }
            let v227 = 1.0f + p23;
            let v228 = v204 * v227;
            p36 = v228;
            p37 = true;
          }
          case 12u: {
            let v229 = 0.044715f * p14;
            let v230 = v229 * p14;
            let v231 = v230 * p14;
            let v232 = p14 + v231;
            let v233 = 0.7978846f * v232;
            let v234 = abs(v233);
            let v235 = min(v234, 20.0f);
            let v236 = -2.0f * v235;
            let v237 = exp(v236);
            let v238 = 1.0f - v237;
            let v239 = 1.0f + v237;
            let v240 = v238 / v239;
            let v241 = (v233 < 0.0f);
            if v241 {
              let v242 = -v240;
              p16 = v242;
            } else {
              p16 = v240;
            }
            let v243 = 0.5f * p14;
            let v244 = 1.0f + p16;
            let v245 = v243 * v244;
            p36 = v245;
            p37 = true;
          }
          case 13u: {
            let v246 = -p14;
            let v247 = exp(v246);
            let v248 = 1.0f + v247;
            let v249 = p14 / v248;
            p36 = v249;
            p37 = true;
          }
          case 14u: {
            let v250 = v147 * p14;
            let v251 = v250 + v148;
            let v252 = min(1.0f, v251);
            let v253 = max(0.0f, v252);
            p36 = v253;
            p37 = true;
          }
          case 15u: {
            let v254 = p14 / 6.0f;
            let v255 = v254 + 0.5f;
            let v256 = min(1.0f, v255);
            let v257 = max(0.0f, v256);
            let v258 = p14 * v257;
            p36 = v258;
            p37 = true;
          }
          case 16u: {
            let v259 = max(p14, v147);
            let v260 = min(v259, v148);
            p36 = v260;
            p37 = true;
          }
          case 17u: {
            let v261 = (p14 >= 0.0f);
            if v261 {
              p15 = p14;
            } else {
              let v262 = v147 * p14;
              p15 = v262;
            }
            p36 = p15;
            p37 = true;
          }
          default: {
            p36 = p5;
            p37 = false;
          }
        }
        if p37 {
          p38 = p36;
          break;
        }
        p38 = p14;
        break;
      }
      loop {
        if v55 {
          loop {
            let v263 = bitcast<u32>(p38);
            let v264 = v263 >> 16u;
            let v265 = v264 & 32768u;
            let v266 = v263 & 2147483647u;
            let v267 = (v266 > 2139095040u);
            if v267 {
              let v268 = v265 | 32256u;
              p47 = v268;
              break;
            }
            let v269 = (v266 >= 1199566848u);
            if v269 {
              let v270 = v265 | 31744u;
              p47 = v270;
              break;
            }
            let v271 = (v266 < 855638017u);
            if v271 {
              p47 = v265;
              break;
            }
            let v272 = v266 >> 23u;
            let v273 = (v272 < 113u);
            if v273 {
              let v274 = v266 & 8388607u;
              let v275 = v274 | 8388608u;
              let v276 = 126u - v272;
              let v277 = v276 & 31u;
              let v278 = v275 >> v277;
              let v279 = 1u << v277;
              let v280 = v279 - 1u;
              let v281 = v275 & v280;
              let v282 = v276 - 1u;
              let v283 = v282 & 31u;
              let v284 = 1u << v283;
              let v285 = (v281 > v284);
              if v285 {
                p45 = v285;
              } else {
                let v286 = (v281 == v284);
                if v286 {
                  let v287 = v278 & 1u;
                  let v288 = (v287 != 0u);
                  p44 = v288;
                } else {
                  p44 = v286;
                }
                p45 = p44;
              }
              if p45 {
                let v289 = v278 + 1u;
                p46 = v289;
              } else {
                p46 = v278;
              }
              let v290 = v265 | p46;
              p47 = v290;
              break;
            }
            let v291 = v266 & 8388607u;
            let v292 = v272 - 112u;
            let v293 = v292 << 10u;
            let v294 = v291 >> 13u;
            let v295 = v293 | v294;
            let v296 = v291 & 8191u;
            let v297 = (v296 > 4096u);
            if v297 {
              p42 = v297;
            } else {
              let v298 = (v296 == 4096u);
              if v298 {
                let v299 = v295 & 1u;
                let v300 = (v299 != 0u);
                p41 = v300;
              } else {
                p41 = v298;
              }
              p42 = p41;
            }
            if p42 {
              let v301 = v295 + 1u;
              p43 = v301;
            } else {
              p43 = v295;
            }
            let v302 = v265 | p43;
            p47 = v302;
            break;
          }
          p48 = p47;
          break;
        }
        let v303 = (v54 == 2u);
        if v303 {
          loop {
            let v304 = bitcast<u32>(p38);
            let v305 = v304 & 2139095040u;
            let v306 = (v305 == 2139095040u);
            if v306 {
              let v307 = v304 & 8388607u;
              let v308 = (v307 != 0u);
              p39 = v308;
            } else {
              p39 = v306;
            }
            if p39 {
              let v309 = v304 >> 16u;
              let v310 = v309 | 64u;
              let v311 = v310 & 65535u;
              p40 = v311;
              break;
            }
            let v312 = v304 + 32767u;
            let v313 = v304 >> 16u;
            let v314 = v313 & 1u;
            let v315 = v312 + v314;
            let v316 = v315 >> 16u;
            p40 = v316;
            break;
          }
          p48 = p40;
          break;
        }
        let v317 = bitcast<u32>(p38);
        p48 = v317;
        break;
      }
      if v76 {
        let v318 = p3 * 8u;
        let v319 = p7 * v318;
        let v320 = (p3 == 2u);
        if v320 {
          p49 = 65535u;
        } else {
          p49 = 255u;
        }
        let v321 = v319 & 31u;
        let v322 = p49 << v321;
        let v323 = ~v322;
        let v324 = p6 & v323;
        let v325 = p48 << v321;
        let v326 = v325 & v322;
        let v327 = v324 | v326;
        p50 = v327;
      } else {
        p50 = p48;
      }
      p51 = p38;
      p52 = p50;
      continuing {
        v328 = p7 + 1u;
        p5 = p51;
        p6 = p52;
        p7 = v328;
      }
    }
    let v329 = v71 * 4u;
    let v330 = v329 >> 2u;
    UY[(v330 * 4u) >> 2u] = p6;
    break;
  }
  return;
}
