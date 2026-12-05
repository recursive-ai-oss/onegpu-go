var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> ap: array<vec4<u32>, 2>;
@group(0) @binding(0) var<storage, read_write> AO: array<atomic<u32>>;
@group(0) @binding(1) var<storage, read_write> AU: array<u32>;
@group(0) @binding(2) var<storage, read_write> AK: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn ScApply(@builtin(workgroup_id) a_ScApply_gid: vec3<u32>, @builtin(local_invocation_id) a_ScApply_tid: vec3<u32>) {
  var l0_ks: array<u32, 8>;
  var l1_us: array<u32, 8>;
  var p3: bool;
  var p4: bool;
  var p5: bool;
  var p6: u32;
  var p7: i32;
  var p8: i32;
  var p9: i32;
  var p10: bool;
  var p11: bool;
  var p12: bool;
  var p13: f32;
  var p14: f32;
  var p15: f32;
  var p16: u32;
  var p17: f32;
  var p18: f32;
  var p19: bool;
  var p20: bool;
  var p21: bool;
  var p22: f32;
  var p23: f32;
  var p24: f32;
  var p25: bool;
  var p26: bool;
  var p27: u32;
  var p28: bool;
  var p29: bool;
  var p30: u32;
  var p31: u32;
  var p32: u32;
  var p33: bool;
  var p34: bool;
  var p35: bool;
  var p36: u32;
  var p37: u32;
  var p38: bool;
  var p39: bool;
  var p40: bool;
  var p41: u32;
  var p42: u32;
  var p43: u32;
  var p44: u32;
  var p45: u32;
  var p46: u32;
  var p47: u32;
  var p48: u32;
  var p49: u32;
  var p50: bool;
  var p51: u32;
  var p52: u32;
  var p53: bool;
  var p54: i32;
  var p55: i32;
  var p56: i32;
  var p57: bool;
  var p58: bool;
  var p59: bool;
  var p60: f32;
  var p61: f32;
  var p62: f32;
  var p63: u32;
  var p64: u32;
  var p65: u32;
  var p66: bool;
  var p67: u32;
  var p68: u32;
  var v250: u32;
  let v68 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v68;
  let v69 = a_ScApply_gid;
  let v70 = a_ScApply_tid;
  loop {
    let v71 = ap[1][2];
    let v72 = v69[1];
    let v73 = v72 * v71;
    let v74 = v69[0];
    let v75 = v73 + v74;
    let v76 = v75 * 256u;
    let v77 = v70[0];
    let v78 = v76 + v77;
    let v79 = ap[0][0];
    let v80 = (v78 >= v79);
    if v80 {
      break;
    }
    let v81 = v78 * 4u;
    let v82 = v81 >> 2u;
    let v83 = AK[(v82 * 4u) >> 2u];
    let v84 = ap[1][1];
    let v85 = (v83 == v84);
    if v85 {
      break;
    }
    let v86 = (v78 > 0u);
    if v86 {
      let v87 = v78 - 1u;
      let v88 = v87 * 4u;
      let v89 = v88 >> 2u;
      let v90 = AK[(v89 * 4u) >> 2u];
      let v91 = (v90 == v83);
      p3 = v91;
    } else {
      p3 = v86;
    }
    if p3 {
      break;
    }
    let v92 = ap[0][3];
    let v93 = v92 + v83;
    let v94 = ap[0][1];
    let v95 = (v94 == 0u);
    if v95 {
      p4 = v95;
    } else {
      let v96 = (v94 == 3u);
      p4 = v96;
    }
    if p4 {
      p5 = p4;
    } else {
      let v97 = (v94 == 4u);
      p5 = v97;
    }
    if p5 {
      let v98 = v93 * 4u;
      let v99 = v98 >> 2u;
      let v100 = atomicLoad(&AO[(v99 * 4u) >> 2u]);
      p46 = v100;
      p47 = v78;
      loop {
        let v101 = (p47 < v79);
        if !(v101) {
          p52 = p46;
          break;
        }
        l0_ks = array<u32, 8>();
        l1_us = array<u32, 8>();
        p48 = 0u;
        loop {
          let v102 = (p48 < 8u);
          if !(v102) {
            break;
          }
          let v103 = p47 + p48;
          let v104 = (v103 < v79);
          if v104 {
            let v105 = v103 * 4u;
            let v106 = v105 >> 2u;
            let v107 = AK[(v106 * 4u) >> 2u];
            p67 = v107;
          } else {
            let v108 = v84 + 1u;
            p67 = v108;
          }
          l0_ks[p48] = p67;
          if v104 {
            let v109 = ap[1][0];
            let v110 = v79 + p47;
            let v111 = v110 + p48;
            let v112 = v111 * 4u;
            let v113 = v112 >> 2u;
            let v114 = AK[(v113 * 4u) >> 2u];
            let v115 = v109 + v114;
            let v116 = v115 * 4u;
            let v117 = v116 >> 2u;
            let v118 = AU[(v117 * 4u) >> 2u];
            p68 = v118;
          } else {
            p68 = 0u;
          }
          l1_us[p48] = p68;
          continuing {
            let v119 = p48 + 1u;
            p48 = v119;
          }
        }
        p49 = p46;
        p50 = true;
        p51 = 0u;
        loop {
          let v120 = (p51 < 8u);
          if !(v120) {
            break;
          }
          if p50 {
            let v121 = l0_ks[p51];
            let v122 = (v121 == v83);
            p53 = v122;
          } else {
            p53 = p50;
          }
          if p53 {
            let v123 = ap[0][2];
            let v124 = (v123 == 0u);
            if v124 {
              let v125 = l1_us[p51];
              p64 = v125;
            } else {
              if v95 {
                let v126 = bitcast<f32>(p49);
                let v127 = l1_us[p51];
                let v128 = bitcast<f32>(v127);
                loop {
                  let v129 = (v123 == 1u);
                  if v129 {
                    let v130 = v126 + v128;
                    p62 = v130;
                    break;
                  }
                  let v131 = (v123 == 2u);
                  if v131 {
                    let v132 = v126 * v128;
                    p62 = v132;
                    break;
                  }
                  let v133 = p49 & 2139095040u;
                  let v134 = (v133 == 2139095040u);
                  if v134 {
                    let v135 = p49 & 8388607u;
                    let v136 = (v135 != 0u);
                    p57 = v136;
                  } else {
                    p57 = v134;
                  }
                  if p57 {
                    p59 = p57;
                  } else {
                    let v137 = v127 & 2139095040u;
                    let v138 = (v137 == 2139095040u);
                    if v138 {
                      let v139 = v127 & 8388607u;
                      let v140 = (v139 != 0u);
                      p58 = v140;
                    } else {
                      p58 = v138;
                    }
                    p59 = p58;
                  }
                  if p59 {
                    p62 = bitcast<f32>(const_bits_7fc00000);
                    break;
                  }
                  let v141 = p49 | v127;
                  let v142 = v141 & 2147483647u;
                  let v143 = (v142 == 0u);
                  if v143 {
                    p62 = v126;
                    break;
                  }
                  let v144 = (v123 == 3u);
                  if v144 {
                    let v145 = (v128 < v126);
                    if v145 {
                      p61 = v128;
                    } else {
                      p61 = v126;
                    }
                    p62 = p61;
                    break;
                  }
                  let v146 = (v128 > v126);
                  if v146 {
                    p60 = v128;
                  } else {
                    p60 = v126;
                  }
                  p62 = p60;
                  break;
                }
                let v147 = bitcast<u32>(p62);
                p63 = v147;
              } else {
                let v148 = i32(p49);
                let v149 = l1_us[p51];
                let v150 = i32(v149);
                loop {
                  let v151 = (v123 == 1u);
                  if v151 {
                    let v152 = v148 + v150;
                    p56 = v152;
                    break;
                  }
                  let v153 = (v123 == 2u);
                  if v153 {
                    let v154 = v148 * v150;
                    p56 = v154;
                    break;
                  }
                  let v155 = (v123 == 3u);
                  if v155 {
                    let v156 = (v150 < v148);
                    if v156 {
                      p55 = v150;
                    } else {
                      p55 = v148;
                    }
                    p56 = p55;
                    break;
                  }
                  let v157 = (v150 > v148);
                  if v157 {
                    p54 = v150;
                  } else {
                    p54 = v148;
                  }
                  p56 = p54;
                  break;
                }
                let v158 = u32(p56);
                p63 = v158;
              }
              p64 = p63;
            }
            p65 = p64;
            p66 = p50;
          } else {
            p65 = p49;
            p66 = false;
          }
          continuing {
            let v159 = p51 + 1u;
            p49 = p65;
            p50 = p66;
            p51 = v159;
          }
        }
        let v160 = !p50;
        if v160 {
          p52 = p49;
          break;
        }
        continuing {
          let v161 = p47 + 8u;
          p46 = p49;
          p47 = v161;
        }
      }
      atomicStore(&AO[(v99 * 4u) >> 2u], p52);
      break;
    }
    p6 = v78;
    loop {
      let v162 = (p6 < v79);
      if !(v162) {
        break;
      }
      let v163 = p6 * 4u;
      let v164 = v163 >> 2u;
      let v165 = AK[(v164 * 4u) >> 2u];
      let v166 = (v165 != v83);
      if v166 {
        break;
      }
      let v167 = ap[0][2];
      let v168 = ap[1][0];
      let v169 = v79 + p6;
      let v170 = v169 * 4u;
      let v171 = v170 >> 2u;
      let v172 = AK[(v171 * 4u) >> 2u];
      let v173 = v168 + v172;
      loop {
        let v174 = (v94 == 5u);
        if v174 {
          let v175 = v173 * 8u;
          let v176 = v175 >> 2u;
          let v177 = AU[(v176 * 4u) >> 2u];
          let v178 = v175 + 4u;
          let v179 = v178 >> 2u;
          let v180 = AU[(v179 * 4u) >> 2u];
          let v181 = (v167 == 0u);
          if v181 {
            let v182 = v93 * 8u;
            let v183 = v182 >> 2u;
            atomicStore(&AO[(v183 * 4u) >> 2u], v177);
            let v184 = v182 + 4u;
            let v185 = v184 >> 2u;
            atomicStore(&AO[(v185 * 4u) >> 2u], v180);
            break;
          }
          let v186 = v93 * 8u;
          let v187 = v186 >> 2u;
          let v188 = atomicLoad(&AO[(v187 * 4u) >> 2u]);
          let v189 = v186 + 4u;
          let v190 = v189 >> 2u;
          let v191 = atomicLoad(&AO[(v190 * 4u) >> 2u]);
          loop {
            let v192 = (v167 == 1u);
            if v192 {
              let v193 = v188 + v177;
              let v194 = v191 + v180;
              let v195 = (v193 < v188);
              if v195 {
                p43 = 1u;
              } else {
                p43 = 0u;
              }
              let v196 = v194 + p43;
              p44 = v193;
              p45 = v196;
              break;
            }
            let v197 = (v167 == 2u);
            if v197 {
              let v198 = v188 & 65535u;
              let v199 = v188 >> 16u;
              let v200 = v177 & 65535u;
              let v201 = v177 >> 16u;
              let v202 = v198 * v200;
              let v203 = v198 * v201;
              let v204 = v199 * v200;
              let v205 = v199 * v201;
              let v206 = v202 >> 16u;
              let v207 = v203 & 65535u;
              let v208 = v206 + v207;
              let v209 = v204 & 65535u;
              let v210 = v208 + v209;
              let v211 = v202 & 65535u;
              let v212 = v210 << 16u;
              let v213 = v211 | v212;
              let v214 = v203 >> 16u;
              let v215 = v205 + v214;
              let v216 = v204 >> 16u;
              let v217 = v215 + v216;
              let v218 = v210 >> 16u;
              let v219 = v217 + v218;
              let v220 = v188 * v180;
              let v221 = v191 * v177;
              let v222 = v220 + v221;
              let v223 = v219 + v222;
              p44 = v213;
              p45 = v223;
              break;
            }
            let v224 = (v167 == 3u);
            if v224 {
              loop {
                let v225 = v180 & 2147483648u;
                let v226 = (v225 != 0u);
                let v227 = v191 & 2147483648u;
                let v228 = (v227 != 0u);
                let v229 = (v226 != v228);
                if v229 {
                  p40 = v226;
                  break;
                }
                let v230 = (v180 < v191);
                if v230 {
                  p39 = v230;
                } else {
                  let v231 = (v180 == v191);
                  if v231 {
                    let v232 = (v177 < v188);
                    p38 = v232;
                  } else {
                    p38 = v231;
                  }
                  p39 = p38;
                }
                p40 = p39;
                break;
              }
              if p40 {
                p41 = v177;
                p42 = v180;
              } else {
                p41 = v188;
                p42 = v191;
              }
              p44 = p41;
              p45 = p42;
              break;
            }
            loop {
              let v233 = v191 & 2147483648u;
              let v234 = (v233 != 0u);
              let v235 = v180 & 2147483648u;
              let v236 = (v235 != 0u);
              let v237 = (v234 != v236);
              if v237 {
                p35 = v234;
                break;
              }
              let v238 = (v191 < v180);
              if v238 {
                p34 = v238;
              } else {
                let v239 = (v191 == v180);
                if v239 {
                  let v240 = (v188 < v177);
                  p33 = v240;
                } else {
                  p33 = v239;
                }
                p34 = p33;
              }
              p35 = p34;
              break;
            }
            if p35 {
              p36 = v177;
              p37 = v180;
            } else {
              p36 = v188;
              p37 = v191;
            }
            p44 = p36;
            p45 = p37;
            break;
          }
          atomicStore(&AO[(v187 * 4u) >> 2u], p44);
          atomicStore(&AO[(v190 * 4u) >> 2u], p45);
          break;
        }
        let v241 = (v94 == 1u);
        if v241 {
          loop {
            let v242 = v173 >> 1u;
            let v243 = v242 * 4u;
            let v244 = v243 >> 2u;
            let v245 = AU[(v244 * 4u) >> 2u];
            let v246 = v173 & 1u;
            let v247 = v246 * 16u;
            let v248 = v247 & 31u;
            let v249 = v245 >> v248;
            v250 = v249 & 65535u;
            break;
          }
          let v251 = v93 & 1u;
          let v252 = v93 >> 1u;
          let v253 = v252 * 4u;
          p16 = 0u;
          loop {
            let v254 = (p16 < 1000000u);
            if !(v254) {
              break;
            }
            let v255 = v253 >> 2u;
            let v256 = atomicLoad(&AO[(v255 * 4u) >> 2u]);
            let v257 = v251 * 16u;
            let v258 = v257 & 31u;
            let v259 = v256 >> v258;
            let v260 = v259 & 65535u;
            let v261 = (v167 != 0u);
            if v261 {
              loop {
                let v262 = v260 & 32768u;
                let v263 = v262 << 16u;
                let v264 = v260 >> 10u;
                let v265 = v264 & 31u;
                let v266 = v260 & 1023u;
                let v267 = (v265 == 31u);
                if v267 {
                  let v268 = v263 | 2139095040u;
                  let v269 = v266 << 13u;
                  let v270 = v268 | v269;
                  let v271 = bitcast<f32>(v270);
                  p17 = v271;
                  break;
                }
                let v272 = (v265 == 0u);
                if v272 {
                  let v273 = (v266 == 0u);
                  if v273 {
                    let v274 = bitcast<f32>(v263);
                    p17 = v274;
                    break;
                  }
                  let v275 = f32(v266);
                  let v276 = v275 * 5.9604645E-8f;
                  let v277 = bitcast<u32>(v276);
                  let v278 = v277 | v263;
                  let v279 = bitcast<f32>(v278);
                  p17 = v279;
                  break;
                }
                let v280 = v265 + 112u;
                let v281 = v280 << 23u;
                let v282 = v263 | v281;
                let v283 = v266 << 13u;
                let v284 = v282 | v283;
                let v285 = bitcast<f32>(v284);
                p17 = v285;
                break;
              }
              loop {
                let v286 = v250 & 32768u;
                let v287 = v286 << 16u;
                let v288 = v250 >> 10u;
                let v289 = v288 & 31u;
                let v290 = v250 & 1023u;
                let v291 = (v289 == 31u);
                if v291 {
                  let v292 = v287 | 2139095040u;
                  let v293 = v290 << 13u;
                  let v294 = v292 | v293;
                  let v295 = bitcast<f32>(v294);
                  p18 = v295;
                  break;
                }
                let v296 = (v289 == 0u);
                if v296 {
                  let v297 = (v290 == 0u);
                  if v297 {
                    let v298 = bitcast<f32>(v287);
                    p18 = v298;
                    break;
                  }
                  let v299 = f32(v290);
                  let v300 = v299 * 5.9604645E-8f;
                  let v301 = bitcast<u32>(v300);
                  let v302 = v301 | v287;
                  let v303 = bitcast<f32>(v302);
                  p18 = v303;
                  break;
                }
                let v304 = v289 + 112u;
                let v305 = v304 << 23u;
                let v306 = v287 | v305;
                let v307 = v290 << 13u;
                let v308 = v306 | v307;
                let v309 = bitcast<f32>(v308);
                p18 = v309;
                break;
              }
              loop {
                let v310 = (v167 == 1u);
                if v310 {
                  let v311 = p17 + p18;
                  p24 = v311;
                  break;
                }
                let v312 = (v167 == 2u);
                if v312 {
                  let v313 = p17 * p18;
                  p24 = v313;
                  break;
                }
                let v314 = bitcast<u32>(p17);
                let v315 = v314 & 2139095040u;
                let v316 = (v315 == 2139095040u);
                if v316 {
                  let v317 = v314 & 8388607u;
                  let v318 = (v317 != 0u);
                  p19 = v318;
                } else {
                  p19 = v316;
                }
                if p19 {
                  p21 = p19;
                } else {
                  let v319 = bitcast<u32>(p18);
                  let v320 = v319 & 2139095040u;
                  let v321 = (v320 == 2139095040u);
                  if v321 {
                    let v322 = v319 & 8388607u;
                    let v323 = (v322 != 0u);
                    p20 = v323;
                  } else {
                    p20 = v321;
                  }
                  p21 = p20;
                }
                if p21 {
                  p24 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v324 = bitcast<u32>(p18);
                let v325 = v314 | v324;
                let v326 = v325 & 2147483647u;
                let v327 = (v326 == 0u);
                if v327 {
                  p24 = p17;
                  break;
                }
                let v328 = (v167 == 3u);
                if v328 {
                  let v329 = (p18 < p17);
                  if v329 {
                    p23 = p18;
                  } else {
                    p23 = p17;
                  }
                  p24 = p23;
                  break;
                }
                let v330 = (p18 > p17);
                if v330 {
                  p22 = p18;
                } else {
                  p22 = p17;
                }
                p24 = p22;
                break;
              }
              loop {
                let v331 = bitcast<u32>(p24);
                let v332 = v331 >> 16u;
                let v333 = v332 & 32768u;
                let v334 = v331 & 2147483647u;
                let v335 = (v334 > 2139095040u);
                if v335 {
                  let v336 = v333 | 32256u;
                  p31 = v336;
                  break;
                }
                let v337 = (v334 >= 1199566848u);
                if v337 {
                  let v338 = v333 | 31744u;
                  p31 = v338;
                  break;
                }
                let v339 = (v334 < 855638017u);
                if v339 {
                  p31 = v333;
                  break;
                }
                let v340 = v334 >> 23u;
                let v341 = (v340 < 113u);
                if v341 {
                  let v342 = v334 & 8388607u;
                  let v343 = v342 | 8388608u;
                  let v344 = 126u - v340;
                  let v345 = v344 & 31u;
                  let v346 = v343 >> v345;
                  let v347 = 1u << v345;
                  let v348 = v347 - 1u;
                  let v349 = v343 & v348;
                  let v350 = v344 - 1u;
                  let v351 = v350 & 31u;
                  let v352 = 1u << v351;
                  let v353 = (v349 > v352);
                  if v353 {
                    p29 = v353;
                  } else {
                    let v354 = (v349 == v352);
                    if v354 {
                      let v355 = v346 & 1u;
                      let v356 = (v355 != 0u);
                      p28 = v356;
                    } else {
                      p28 = v354;
                    }
                    p29 = p28;
                  }
                  if p29 {
                    let v357 = v346 + 1u;
                    p30 = v357;
                  } else {
                    p30 = v346;
                  }
                  let v358 = v333 | p30;
                  p31 = v358;
                  break;
                }
                let v359 = v334 & 8388607u;
                let v360 = v340 - 112u;
                let v361 = v360 << 10u;
                let v362 = v359 >> 13u;
                let v363 = v361 | v362;
                let v364 = v359 & 8191u;
                let v365 = (v364 > 4096u);
                if v365 {
                  p26 = v365;
                } else {
                  let v366 = (v364 == 4096u);
                  if v366 {
                    let v367 = v363 & 1u;
                    let v368 = (v367 != 0u);
                    p25 = v368;
                  } else {
                    p25 = v366;
                  }
                  p26 = p25;
                }
                if p26 {
                  let v369 = v363 + 1u;
                  p27 = v369;
                } else {
                  p27 = v363;
                }
                let v370 = v333 | p27;
                p31 = v370;
                break;
              }
              p32 = p31;
            } else {
              p32 = v250;
            }
            let v371 = 65535u << v258;
            let v372 = ~v371;
            let v373 = v256 & v372;
            let v374 = p32 << v258;
            let v375 = v374 & v371;
            let v376 = v373 | v375;
            var v377: u32;
            loop {
              let v378 = atomicCompareExchangeWeak(&AO[(v255 * 4u) >> 2u], v256, v376);
              if v378.exchanged || v378.old_value != v256 {
                v377 = v378.old_value;
                break;
              }
            }
            let v379 = v377;
            let v380 = (v379 == v256);
            if v380 {
              break;
            }
            continuing {
              let v381 = p16 + 1u;
              p16 = v381;
            }
          }
          break;
        }
        let v382 = v173 * 4u;
        let v383 = v382 >> 2u;
        let v384 = AU[(v383 * 4u) >> 2u];
        let v385 = (v167 == 0u);
        if v385 {
          let v386 = v93 * 4u;
          let v387 = v386 >> 2u;
          atomicStore(&AO[(v387 * 4u) >> 2u], v384);
          break;
        }
        let v388 = v93 * 4u;
        let v389 = v388 >> 2u;
        let v390 = atomicLoad(&AO[(v389 * 4u) >> 2u]);
        if v95 {
          let v391 = bitcast<f32>(v390);
          let v392 = bitcast<f32>(v384);
          loop {
            let v393 = (v167 == 1u);
            if v393 {
              let v394 = v391 + v392;
              p15 = v394;
              break;
            }
            let v395 = (v167 == 2u);
            if v395 {
              let v396 = v391 * v392;
              p15 = v396;
              break;
            }
            let v397 = v390 & 2139095040u;
            let v398 = (v397 == 2139095040u);
            if v398 {
              let v399 = v390 & 8388607u;
              let v400 = (v399 != 0u);
              p10 = v400;
            } else {
              p10 = v398;
            }
            if p10 {
              p12 = p10;
            } else {
              let v401 = v384 & 2139095040u;
              let v402 = (v401 == 2139095040u);
              if v402 {
                let v403 = v384 & 8388607u;
                let v404 = (v403 != 0u);
                p11 = v404;
              } else {
                p11 = v402;
              }
              p12 = p11;
            }
            if p12 {
              p15 = bitcast<f32>(const_bits_7fc00000);
              break;
            }
            let v405 = v390 | v384;
            let v406 = v405 & 2147483647u;
            let v407 = (v406 == 0u);
            if v407 {
              p15 = v391;
              break;
            }
            let v408 = (v167 == 3u);
            if v408 {
              let v409 = (v392 < v391);
              if v409 {
                p14 = v392;
              } else {
                p14 = v391;
              }
              p15 = p14;
              break;
            }
            let v410 = (v392 > v391);
            if v410 {
              p13 = v392;
            } else {
              p13 = v391;
            }
            p15 = p13;
            break;
          }
          let v411 = bitcast<u32>(p15);
          atomicStore(&AO[(v389 * 4u) >> 2u], v411);
        } else {
          let v412 = i32(v390);
          let v413 = i32(v384);
          loop {
            let v414 = (v167 == 1u);
            if v414 {
              let v415 = v412 + v413;
              p9 = v415;
              break;
            }
            let v416 = (v167 == 2u);
            if v416 {
              let v417 = v412 * v413;
              p9 = v417;
              break;
            }
            let v418 = (v167 == 3u);
            if v418 {
              let v419 = (v413 < v412);
              if v419 {
                p8 = v413;
              } else {
                p8 = v412;
              }
              p9 = p8;
              break;
            }
            let v420 = (v413 > v412);
            if v420 {
              p7 = v413;
            } else {
              p7 = v412;
            }
            p9 = p7;
            break;
          }
          let v421 = u32(p9);
          atomicStore(&AO[(v389 * 4u) >> 2u], v421);
        }
        break;
      }
      continuing {
        let v422 = p6 + 1u;
        p6 = v422;
      }
    }
    break;
  }
  return;
}
