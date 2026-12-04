var<private> kErfInv: array<f32, 80>;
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
  var v58: bool;
  var v332: u32;
  let v54 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v54;
  let v55 = a_EWUnary_gid;
  let v56 = a_EWUnary_tid;
  loop {
    let v57 = up[1][2];
    loop {
      v58 = (v57 == 1u);
      if v58 {
        p1 = v58;
      } else {
        let v59 = (v57 == 2u);
        p1 = v59;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v60 = (v57 == 6u);
      if v60 {
        p2 = v60;
      } else {
        let v61 = (v57 == 7u);
        p2 = v61;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v62 = (v57 == 5u);
      if v62 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v63 = 4u / p3;
    let v64 = up[1][3];
    let v65 = v55[1];
    let v66 = v65 * v64;
    let v67 = v55[0];
    let v68 = v66 + v67;
    let v69 = v68 * 256u;
    let v70 = v56[0];
    let v71 = v69 + v70;
    let v72 = up[0][2];
    let v73 = v72 / v63;
    let v74 = v71 + v73;
    let v75 = v74 * v63;
    let v76 = up[0][0];
    let v77 = v72 + v76;
    let v78 = (v75 >= v77);
    if v78 {
      break;
    }
    let v79 = (v63 > 1u);
    if v79 {
      let v80 = v74 * 4u;
      let v81 = v80 >> 2u;
      let v82 = UY[(v81 * 4u) >> 2u];
      p4 = v82;
    } else {
      p4 = 0u;
    }
    p5 = f32();
    p6 = p4;
    p7 = 0u;
    loop {
      let v83 = (p7 < v63);
      if !(v83) {
        break;
      }
      let v84 = v75 + p7;
      let v85 = i32(v84);
      let v86 = i32(v72);
      let v87 = v85 - v86;
      let v88 = (v87 < 0i);
      if v88 {
        p8 = v88;
      } else {
        let v89 = i32(v76);
        let v90 = (v87 >= v89);
        p8 = v90;
      }
      if p8 {
        p53 = p5;
        p54 = p6;
        continue;
      }
      let v91 = up[0][1];
      let v92 = u32(v87);
      let v93 = v91 + v92;
      loop {
        if v58 {
          p9 = v58;
        } else {
          let v94 = (v57 == 2u);
          p9 = v94;
        }
        if p9 {
          p11 = 2u;
          break;
        }
        let v95 = (v57 == 6u);
        if v95 {
          p10 = v95;
        } else {
          let v96 = (v57 == 7u);
          p10 = v96;
        }
        if p10 {
          p11 = 1u;
          break;
        }
        let v97 = (v57 == 5u);
        if v97 {
          p11 = 8u;
          break;
        }
        p11 = 4u;
        break;
      }
      loop {
        let v98 = (p11 == 4u);
        if v98 {
          let v99 = v93 * 4u;
          let v100 = v99 >> 2u;
          let v101 = UX[(v100 * 4u) >> 2u];
          p12 = v101;
          break;
        }
        let v102 = (p11 == 2u);
        if v102 {
          let v103 = v93 >> 1u;
          let v104 = v103 * 4u;
          let v105 = v104 >> 2u;
          let v106 = UX[(v105 * 4u) >> 2u];
          let v107 = v93 & 1u;
          let v108 = v107 * 16u;
          let v109 = v108 & 31u;
          let v110 = v106 >> v109;
          let v111 = v110 & 65535u;
          p12 = v111;
          break;
        }
        let v112 = v93 >> 2u;
        let v113 = v112 * 4u;
        let v114 = v113 >> 2u;
        let v115 = UX[(v114 * 4u) >> 2u];
        let v116 = v93 & 3u;
        let v117 = v116 * 8u;
        let v118 = v117 & 31u;
        let v119 = v115 >> v118;
        let v120 = v119 & 255u;
        p12 = v120;
        break;
      }
      loop {
        if v58 {
          loop {
            let v121 = p12 & 32768u;
            let v122 = v121 << 16u;
            let v123 = p12 >> 10u;
            let v124 = v123 & 31u;
            let v125 = p12 & 1023u;
            let v126 = (v124 == 31u);
            if v126 {
              let v127 = v122 | 2139095040u;
              let v128 = v125 << 13u;
              let v129 = v127 | v128;
              let v130 = bitcast<f32>(v129);
              p13 = v130;
              break;
            }
            let v131 = (v124 == 0u);
            if v131 {
              let v132 = (v125 == 0u);
              if v132 {
                let v133 = bitcast<f32>(v122);
                p13 = v133;
                break;
              }
              let v134 = f32(v125);
              let v135 = v134 * 5.9604645E-8f;
              let v136 = bitcast<u32>(v135);
              let v137 = v136 | v122;
              let v138 = bitcast<f32>(v137);
              p13 = v138;
              break;
            }
            let v139 = v124 + 112u;
            let v140 = v139 << 23u;
            let v141 = v122 | v140;
            let v142 = v125 << 13u;
            let v143 = v141 | v142;
            let v144 = bitcast<f32>(v143);
            p13 = v144;
            break;
          }
          p14 = p13;
          break;
        }
        let v145 = (v57 == 2u);
        if v145 {
          let v146 = p12 << 16u;
          let v147 = bitcast<f32>(v146);
          p14 = v147;
          break;
        }
        let v148 = bitcast<f32>(p12);
        p14 = v148;
        break;
      }
      let v149 = up[0][3];
      let v150 = bitcast<f32>(up[1][0]);
      let v151 = bitcast<f32>(up[1][1]);
      loop {
        switch v149 {
          case 1u: {
            let v152 = bitcast<u32>(p14);
            let v153 = v152 ^ 2147483648u;
            let v154 = bitcast<f32>(v153);
            p38 = v154;
            p39 = true;
          }
          case 2u: {
            let v155 = bitcast<u32>(p14);
            let v156 = v155 & 2147483647u;
            let v157 = bitcast<f32>(v156);
            p38 = v157;
            p39 = true;
          }
          case 3u: {
            let v158 = sqrt(p14);
            p38 = v158;
            p39 = true;
          }
          case 4u: {
            let v159 = 1.0f / p14;
            p38 = v159;
            p39 = true;
          }
          case 5u: {
            let v160 = exp(p14);
            p38 = v160;
            p39 = true;
          }
          case 6u: {
            let v161 = log(p14);
            p38 = v161;
            p39 = true;
          }
          case 7u: {
            let v162 = abs(p14);
            let v163 = min(v162, 20.0f);
            let v164 = -2.0f * v163;
            let v165 = exp(v164);
            let v166 = 1.0f - v165;
            let v167 = 1.0f + v165;
            let v168 = v166 / v167;
            let v169 = (p14 < 0.0f);
            if v169 {
              let v170 = -v168;
              p37 = v170;
            } else {
              let v171 = bitcast<u32>(p14);
              let v172 = v171 & 2139095040u;
              let v173 = (v172 == 2139095040u);
              if v173 {
                let v174 = v171 & 8388607u;
                let v175 = (v174 != 0u);
                p35 = v175;
              } else {
                p35 = v173;
              }
              if p35 {
                p36 = p14;
              } else {
                p36 = v168;
              }
              p37 = p36;
            }
            p38 = p37;
            p39 = true;
          }
          case 8u: {
            loop {
              let v176 = abs(p14);
              let v177 = (v176 >= 3.9f);
              if v177 {
                let v178 = (p14 < 0.0f);
                if v178 {
                  p33 = -1.0f;
                } else {
                  p33 = 1.0f;
                }
                p34 = p33;
                break;
              }
              let v179 = v176 * v176;
              let v180 = 2.0f * v179;
              p28 = v176;
              p29 = v176;
              p30 = 0u;
              loop {
                let v181 = (p30 < 80u);
                if !(v181) {
                  p31 = p29;
                  break;
                }
                let v182 = p28 * v180;
                let v183 = kErfInv[p30];
                let v184 = v182 * v183;
                let v185 = p29 + v184;
                let v186 = v185 * 1E-8f;
                let v187 = (v184 < v186);
                if v187 {
                  p31 = v185;
                  break;
                }
                continuing {
                  let v188 = p30 + 1u;
                  p28 = v184;
                  p29 = v185;
                  p30 = v188;
                }
              }
              let v189 = -v179;
              let v190 = exp(v189);
              let v191 = 1.1283792f * v190;
              let v192 = v191 * p31;
              let v193 = (p14 < 0.0f);
              if v193 {
                let v194 = -v192;
                p32 = v194;
              } else {
                p32 = v192;
              }
              p34 = p32;
              break;
            }
            p38 = p34;
            p39 = true;
          }
          case 9u: {
            let v195 = -p14;
            let v196 = exp(v195);
            let v197 = 1.0f + v196;
            let v198 = 1.0f / v197;
            p38 = v198;
            p39 = true;
          }
          case 10u: {
            let v199 = bitcast<u32>(p14);
            let v200 = v199 & 2139095040u;
            let v201 = (v200 == 2139095040u);
            if v201 {
              let v202 = v199 & 8388607u;
              let v203 = (v202 != 0u);
              p26 = v203;
            } else {
              p26 = v201;
            }
            if p26 {
              p27 = p14;
            } else {
              let v204 = max(p14, 0.0f);
              p27 = v204;
            }
            p38 = p27;
            p39 = true;
          }
          case 11u: {
            let v205 = p14 * 0.70710677f;
            loop {
              let v206 = abs(v205);
              let v207 = (v206 >= 3.9f);
              if v207 {
                let v208 = (v205 < 0.0f);
                if v208 {
                  p24 = -1.0f;
                } else {
                  p24 = 1.0f;
                }
                p25 = p24;
                break;
              }
              let v209 = v206 * v206;
              let v210 = 2.0f * v209;
              p19 = v206;
              p20 = v206;
              p21 = 0u;
              loop {
                let v211 = (p21 < 80u);
                if !(v211) {
                  p22 = p20;
                  break;
                }
                let v212 = p19 * v210;
                let v213 = kErfInv[p21];
                let v214 = v212 * v213;
                let v215 = p20 + v214;
                let v216 = v215 * 1E-8f;
                let v217 = (v214 < v216);
                if v217 {
                  p22 = v215;
                  break;
                }
                continuing {
                  let v218 = p21 + 1u;
                  p19 = v214;
                  p20 = v215;
                  p21 = v218;
                }
              }
              let v219 = -v209;
              let v220 = exp(v219);
              let v221 = 1.1283792f * v220;
              let v222 = v221 * p22;
              let v223 = (v205 < 0.0f);
              if v223 {
                let v224 = -v222;
                p23 = v224;
              } else {
                p23 = v222;
              }
              p25 = p23;
              break;
            }
            let v225 = 1.0f + p25;
            let v226 = p14 * 0.5f;
            let v227 = v226 * v225;
            p38 = v227;
            p39 = true;
          }
          case 12u: {
            let v228 = p14 * p14;
            let v229 = v228 * p14;
            let v230 = 0.044715f * v229;
            let v231 = p14 + v230;
            let v232 = 0.7978846f * v231;
            let v233 = abs(v232);
            let v234 = min(v233, 20.0f);
            let v235 = -2.0f * v234;
            let v236 = exp(v235);
            let v237 = 1.0f - v236;
            let v238 = 1.0f + v236;
            let v239 = v237 / v238;
            let v240 = (v232 < 0.0f);
            if v240 {
              let v241 = -v239;
              p18 = v241;
            } else {
              let v242 = bitcast<u32>(v232);
              let v243 = v242 & 2139095040u;
              let v244 = (v243 == 2139095040u);
              if v244 {
                let v245 = v242 & 8388607u;
                let v246 = (v245 != 0u);
                p16 = v246;
              } else {
                p16 = v244;
              }
              if p16 {
                p17 = v232;
              } else {
                p17 = v239;
              }
              p18 = p17;
            }
            let v247 = 1.0f + p18;
            let v248 = 0.5f * p14;
            let v249 = v248 * v247;
            p38 = v249;
            p39 = true;
          }
          case 13u: {
            let v250 = -p14;
            let v251 = exp(v250);
            let v252 = 1.0f + v251;
            let v253 = p14 / v252;
            p38 = v253;
            p39 = true;
          }
          case 14u: {
            let v254 = v150 * p14;
            let v255 = v254 + v151;
            let v256 = min(1.0f, v255);
            let v257 = max(0.0f, v256);
            p38 = v257;
            p39 = true;
          }
          case 15u: {
            let v258 = p14 / 6.0f;
            let v259 = v258 + 0.5f;
            let v260 = min(1.0f, v259);
            let v261 = max(0.0f, v260);
            let v262 = p14 * v261;
            p38 = v262;
            p39 = true;
          }
          case 16u: {
            let v263 = max(p14, v150);
            let v264 = min(v263, v151);
            p38 = v264;
            p39 = true;
          }
          case 17u: {
            let v265 = (p14 >= 0.0f);
            if v265 {
              p15 = p14;
            } else {
              let v266 = v150 * p14;
              p15 = v266;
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
        if v58 {
          loop {
            let v267 = bitcast<u32>(p40);
            let v268 = v267 >> 16u;
            let v269 = v268 & 32768u;
            let v270 = v267 & 2147483647u;
            let v271 = (v270 > 2139095040u);
            if v271 {
              let v272 = v269 | 32256u;
              p49 = v272;
              break;
            }
            let v273 = (v270 >= 1199566848u);
            if v273 {
              let v274 = v269 | 31744u;
              p49 = v274;
              break;
            }
            let v275 = (v270 < 855638017u);
            if v275 {
              p49 = v269;
              break;
            }
            let v276 = v270 >> 23u;
            let v277 = (v276 < 113u);
            if v277 {
              let v278 = v270 & 8388607u;
              let v279 = v278 | 8388608u;
              let v280 = 126u - v276;
              let v281 = v280 & 31u;
              let v282 = v279 >> v281;
              let v283 = 1u << v281;
              let v284 = v283 - 1u;
              let v285 = v279 & v284;
              let v286 = v280 - 1u;
              let v287 = v286 & 31u;
              let v288 = 1u << v287;
              let v289 = (v285 > v288);
              if v289 {
                p47 = v289;
              } else {
                let v290 = (v285 == v288);
                if v290 {
                  let v291 = v282 & 1u;
                  let v292 = (v291 != 0u);
                  p46 = v292;
                } else {
                  p46 = v290;
                }
                p47 = p46;
              }
              if p47 {
                let v293 = v282 + 1u;
                p48 = v293;
              } else {
                p48 = v282;
              }
              let v294 = v269 | p48;
              p49 = v294;
              break;
            }
            let v295 = v270 & 8388607u;
            let v296 = v276 - 112u;
            let v297 = v296 << 10u;
            let v298 = v295 >> 13u;
            let v299 = v297 | v298;
            let v300 = v295 & 8191u;
            let v301 = (v300 > 4096u);
            if v301 {
              p44 = v301;
            } else {
              let v302 = (v300 == 4096u);
              if v302 {
                let v303 = v299 & 1u;
                let v304 = (v303 != 0u);
                p43 = v304;
              } else {
                p43 = v302;
              }
              p44 = p43;
            }
            if p44 {
              let v305 = v299 + 1u;
              p45 = v305;
            } else {
              p45 = v299;
            }
            let v306 = v269 | p45;
            p49 = v306;
            break;
          }
          p50 = p49;
          break;
        }
        let v307 = (v57 == 2u);
        if v307 {
          loop {
            let v308 = bitcast<u32>(p40);
            let v309 = v308 & 2139095040u;
            let v310 = (v309 == 2139095040u);
            if v310 {
              let v311 = v308 & 8388607u;
              let v312 = (v311 != 0u);
              p41 = v312;
            } else {
              p41 = v310;
            }
            if p41 {
              let v313 = v308 >> 16u;
              let v314 = v313 | 64u;
              let v315 = v314 & 65535u;
              p42 = v315;
              break;
            }
            let v316 = v308 + 32767u;
            let v317 = v308 >> 16u;
            let v318 = v317 & 1u;
            let v319 = v316 + v318;
            let v320 = v319 >> 16u;
            p42 = v320;
            break;
          }
          p50 = p42;
          break;
        }
        let v321 = bitcast<u32>(p40);
        p50 = v321;
        break;
      }
      if v79 {
        let v322 = p3 * 8u;
        let v323 = p7 * v322;
        let v324 = (p3 == 2u);
        if v324 {
          p51 = 65535u;
        } else {
          p51 = 255u;
        }
        let v325 = v323 & 31u;
        let v326 = p51 << v325;
        let v327 = ~v326;
        let v328 = p6 & v327;
        let v329 = p50 << v325;
        let v330 = v329 & v326;
        let v331 = v328 | v330;
        p52 = v331;
      } else {
        p52 = p50;
      }
      p53 = p40;
      p54 = p52;
      continuing {
        v332 = p7 + 1u;
        p5 = p53;
        p6 = p54;
        p7 = v332;
      }
    }
    let v333 = v74 * 4u;
    let v334 = v333 >> 2u;
    UY[(v334 * 4u) >> 2u] = p6;
    break;
  }
  return;
}
