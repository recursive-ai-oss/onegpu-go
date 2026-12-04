var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> sp: array<vec4<u32>, 2>;
@group(0) @binding(0) var<storage, read_write> SX: array<u32>;
@group(0) @binding(2) var<storage, read_write> SO: array<u32>;
var<workgroup> ssh: array<f32, 256>;

@compute @workgroup_size(256, 1, 1)
fn SmSoftmax(@builtin(workgroup_id) a_SmSoftmax_gid: vec3<u32>, @builtin(local_invocation_id) a_SmSoftmax_tid: vec3<u32>) {
  var p1: f32;
  var p2: u32;
  var p3: u32;
  var p4: bool;
  var p5: bool;
  var p6: f32;
  var p7: f32;
  var p8: bool;
  var p9: bool;
  var p10: f32;
  var p11: f32;
  var p12: u32;
  var p13: u32;
  var p14: bool;
  var p15: bool;
  var p16: u32;
  var p17: u32;
  var p18: bool;
  var p19: bool;
  var p20: u32;
  var p21: u32;
  var p22: f32;
  var p23: f32;
  var p24: f32;
  var p25: f32;
  var p26: u32;
  var p27: u32;
  var p28: u32;
  var p29: bool;
  var p30: bool;
  var p31: u32;
  var p32: u32;
  var p33: f32;
  var p34: f32;
  var p35: f32;
  var p36: f32;
  var p37: bool;
  var p38: u32;
  var p39: bool;
  var p40: bool;
  var p41: u32;
  var p42: bool;
  var p43: bool;
  var p44: u32;
  var p45: u32;
  var p46: u32;
  var p47: bool;
  var p48: bool;
  var p49: u32;
  var p50: u32;
  var p51: f32;
  var p52: f32;
  var p53: bool;
  var p54: bool;
  var p55: u32;
  var p56: u32;
  var p57: f32;
  var p58: f32;
  var p59: bool;
  var p60: bool;
  var p61: f32;
  var p62: f32;
  var v89: bool;
  var v186: bool;
  var v256: bool;
  let v62 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v62;
  let v63 = a_SmSoftmax_gid;
  let v64 = a_SmSoftmax_tid;
  loop {
    let v65 = v63[1];
    let v66 = sp[1][3];
    let v67 = v65 * v66;
    let v68 = v63[0];
    let v69 = v67 + v68;
    let v70 = v64[0];
    let v71 = sp[0][3];
    let v72 = (v69 >= v71);
    if v72 {
      break;
    }
    let v73 = sp[0][1];
    let v74 = sp[1][1];
    let v75 = v69 / v74;
    let v76 = sp[1][0];
    let v77 = v75 * v76;
    let v78 = v77 * v74;
    let v79 = v73 + v78;
    let v80 = v69 % v74;
    let v81 = v79 + v80;
    let v82 = sp[0][2];
    let v83 = v82 + v78;
    let v84 = v83 + v80;
    p1 = bitcast<f32>(const_bits_ff800000);
    p2 = v70;
    loop {
      let v85 = (p2 < v76);
      if !(v85) {
        break;
      }
      let v86 = sp[0][0];
      let v87 = p2 * v74;
      let v88 = v81 + v87;
      loop {
        v89 = (v86 == 1u);
        if v89 {
          p53 = v89;
        } else {
          let v90 = (v86 == 2u);
          p53 = v90;
        }
        if p53 {
          p55 = 2u;
          break;
        }
        let v91 = (v86 == 6u);
        if v91 {
          p54 = v91;
        } else {
          let v92 = (v86 == 7u);
          p54 = v92;
        }
        if p54 {
          p55 = 1u;
          break;
        }
        let v93 = (v86 == 5u);
        if v93 {
          p55 = 8u;
          break;
        }
        p55 = 4u;
        break;
      }
      loop {
        let v94 = (p55 == 4u);
        if v94 {
          let v95 = v88 * 4u;
          let v96 = v95 >> 2u;
          let v97 = SX[(v96 * 4u) >> 2u];
          p56 = v97;
          break;
        }
        let v98 = (p55 == 2u);
        if v98 {
          let v99 = v88 >> 1u;
          let v100 = v99 * 4u;
          let v101 = v100 >> 2u;
          let v102 = SX[(v101 * 4u) >> 2u];
          let v103 = v88 & 1u;
          let v104 = v103 * 16u;
          let v105 = v104 & 31u;
          let v106 = v102 >> v105;
          let v107 = v106 & 65535u;
          p56 = v107;
          break;
        }
        let v108 = v88 >> 2u;
        let v109 = v108 * 4u;
        let v110 = v109 >> 2u;
        let v111 = SX[(v110 * 4u) >> 2u];
        let v112 = v88 & 3u;
        let v113 = v112 * 8u;
        let v114 = v113 & 31u;
        let v115 = v111 >> v114;
        let v116 = v115 & 255u;
        p56 = v116;
        break;
      }
      loop {
        if v89 {
          loop {
            let v117 = p56 & 32768u;
            let v118 = v117 << 16u;
            let v119 = p56 >> 10u;
            let v120 = v119 & 31u;
            let v121 = p56 & 1023u;
            let v122 = (v120 == 31u);
            if v122 {
              let v123 = v118 | 2139095040u;
              let v124 = v121 << 13u;
              let v125 = v123 | v124;
              let v126 = bitcast<f32>(v125);
              p57 = v126;
              break;
            }
            let v127 = (v120 == 0u);
            if v127 {
              let v128 = (v121 == 0u);
              if v128 {
                let v129 = bitcast<f32>(v118);
                p57 = v129;
                break;
              }
              let v130 = f32(v121);
              let v131 = v130 * 5.9604645E-8f;
              let v132 = bitcast<u32>(v131);
              let v133 = v132 | v118;
              let v134 = bitcast<f32>(v133);
              p57 = v134;
              break;
            }
            let v135 = v120 + 112u;
            let v136 = v135 << 23u;
            let v137 = v118 | v136;
            let v138 = v121 << 13u;
            let v139 = v137 | v138;
            let v140 = bitcast<f32>(v139);
            p57 = v140;
            break;
          }
          p58 = p57;
          break;
        }
        let v141 = (v86 == 2u);
        if v141 {
          let v142 = p56 << 16u;
          let v143 = bitcast<f32>(v142);
          p58 = v143;
          break;
        }
        let v144 = bitcast<f32>(p56);
        p58 = v144;
        break;
      }
      let v145 = bitcast<u32>(p1);
      let v146 = v145 & 2139095040u;
      let v147 = (v146 == 2139095040u);
      if v147 {
        let v148 = v145 & 8388607u;
        let v149 = (v148 != 0u);
        p59 = v149;
      } else {
        p59 = v147;
      }
      if p59 {
        p62 = p1;
      } else {
        let v150 = bitcast<u32>(p58);
        let v151 = v150 & 2139095040u;
        let v152 = (v151 == 2139095040u);
        if v152 {
          let v153 = v150 & 8388607u;
          let v154 = (v153 != 0u);
          p60 = v154;
        } else {
          p60 = v152;
        }
        if p60 {
          p61 = p58;
        } else {
          let v155 = max(p1, p58);
          p61 = v155;
        }
        p62 = p61;
      }
      continuing {
        let v156 = p2 + 256u;
        p1 = p62;
        p2 = v156;
      }
    }
    ssh[v70] = p1;
    workgroupBarrier();
    p3 = 128u;
    loop {
      let v157 = (p3 > 0u);
      if !(v157) {
        break;
      }
      let v158 = (v70 < p3);
      if v158 {
        let v159 = ssh[v70];
        let v160 = v70 + p3;
        let v161 = ssh[v160];
        let v162 = bitcast<u32>(v159);
        let v163 = v162 & 2139095040u;
        let v164 = (v163 == 2139095040u);
        if v164 {
          let v165 = v162 & 8388607u;
          let v166 = (v165 != 0u);
          p4 = v166;
        } else {
          p4 = v164;
        }
        if p4 {
          p7 = v159;
        } else {
          let v167 = bitcast<u32>(v161);
          let v168 = v167 & 2139095040u;
          let v169 = (v168 == 2139095040u);
          if v169 {
            let v170 = v167 & 8388607u;
            let v171 = (v170 != 0u);
            p5 = v171;
          } else {
            p5 = v169;
          }
          if p5 {
            p6 = v161;
          } else {
            let v172 = max(v159, v161);
            p6 = v172;
          }
          p7 = p6;
        }
        ssh[v70] = p7;
      }
      workgroupBarrier();
      continuing {
        let v173 = p3 >> 1u;
        p3 = v173;
      }
    }
    let v174 = ssh[0];
    workgroupBarrier();
    let v175 = bitcast<u32>(v174);
    let v176 = v175 & 2139095040u;
    let v177 = (v176 == 2139095040u);
    if v177 {
      let v178 = v175 & 8388607u;
      let v179 = (v178 != 0u);
      p8 = v179;
    } else {
      p8 = v177;
    }
    if p8 {
      p9 = p8;
    } else {
      let v180 = v175 & 2147483647u;
      let v181 = (v180 == 2139095040u);
      p9 = v181;
    }
    if p9 {
      p10 = 0.0f;
    } else {
      p10 = v174;
    }
    p11 = 0.0f;
    p12 = v70;
    loop {
      let v182 = (p12 < v76);
      if !(v182) {
        break;
      }
      let v183 = sp[0][0];
      let v184 = p12 * v74;
      let v185 = v81 + v184;
      loop {
        v186 = (v183 == 1u);
        if v186 {
          p47 = v186;
        } else {
          let v187 = (v183 == 2u);
          p47 = v187;
        }
        if p47 {
          p49 = 2u;
          break;
        }
        let v188 = (v183 == 6u);
        if v188 {
          p48 = v188;
        } else {
          let v189 = (v183 == 7u);
          p48 = v189;
        }
        if p48 {
          p49 = 1u;
          break;
        }
        let v190 = (v183 == 5u);
        if v190 {
          p49 = 8u;
          break;
        }
        p49 = 4u;
        break;
      }
      loop {
        let v191 = (p49 == 4u);
        if v191 {
          let v192 = v185 * 4u;
          let v193 = v192 >> 2u;
          let v194 = SX[(v193 * 4u) >> 2u];
          p50 = v194;
          break;
        }
        let v195 = (p49 == 2u);
        if v195 {
          let v196 = v185 >> 1u;
          let v197 = v196 * 4u;
          let v198 = v197 >> 2u;
          let v199 = SX[(v198 * 4u) >> 2u];
          let v200 = v185 & 1u;
          let v201 = v200 * 16u;
          let v202 = v201 & 31u;
          let v203 = v199 >> v202;
          let v204 = v203 & 65535u;
          p50 = v204;
          break;
        }
        let v205 = v185 >> 2u;
        let v206 = v205 * 4u;
        let v207 = v206 >> 2u;
        let v208 = SX[(v207 * 4u) >> 2u];
        let v209 = v185 & 3u;
        let v210 = v209 * 8u;
        let v211 = v210 & 31u;
        let v212 = v208 >> v211;
        let v213 = v212 & 255u;
        p50 = v213;
        break;
      }
      loop {
        if v186 {
          loop {
            let v214 = p50 & 32768u;
            let v215 = v214 << 16u;
            let v216 = p50 >> 10u;
            let v217 = v216 & 31u;
            let v218 = p50 & 1023u;
            let v219 = (v217 == 31u);
            if v219 {
              let v220 = v215 | 2139095040u;
              let v221 = v218 << 13u;
              let v222 = v220 | v221;
              let v223 = bitcast<f32>(v222);
              p51 = v223;
              break;
            }
            let v224 = (v217 == 0u);
            if v224 {
              let v225 = (v218 == 0u);
              if v225 {
                let v226 = bitcast<f32>(v215);
                p51 = v226;
                break;
              }
              let v227 = f32(v218);
              let v228 = v227 * 5.9604645E-8f;
              let v229 = bitcast<u32>(v228);
              let v230 = v229 | v215;
              let v231 = bitcast<f32>(v230);
              p51 = v231;
              break;
            }
            let v232 = v217 + 112u;
            let v233 = v232 << 23u;
            let v234 = v215 | v233;
            let v235 = v218 << 13u;
            let v236 = v234 | v235;
            let v237 = bitcast<f32>(v236);
            p51 = v237;
            break;
          }
          p52 = p51;
          break;
        }
        let v238 = (v183 == 2u);
        if v238 {
          let v239 = p50 << 16u;
          let v240 = bitcast<f32>(v239);
          p52 = v240;
          break;
        }
        let v241 = bitcast<f32>(p50);
        p52 = v241;
        break;
      }
      let v242 = p52 - p10;
      let v243 = exp(v242);
      let v244 = p11 + v243;
      continuing {
        let v245 = p12 + 256u;
        p11 = v244;
        p12 = v245;
      }
    }
    ssh[v70] = p11;
    workgroupBarrier();
    p13 = 128u;
    loop {
      let v246 = (p13 > 0u);
      if !(v246) {
        break;
      }
      let v247 = (v70 < p13);
      if v247 {
        let v248 = ssh[v70];
        let v249 = v70 + p13;
        let v250 = ssh[v249];
        let v251 = v248 + v250;
        ssh[v70] = v251;
      }
      workgroupBarrier();
      continuing {
        let v252 = p13 >> 1u;
        p13 = v252;
      }
    }
    let v253 = ssh[0];
    workgroupBarrier();
    let v254 = log(v253);
    let v255 = sp[0][0];
    loop {
      v256 = (v255 == 1u);
      if v256 {
        p14 = v256;
      } else {
        let v257 = (v255 == 2u);
        p14 = v257;
      }
      if p14 {
        p16 = 2u;
        break;
      }
      let v258 = (v255 == 6u);
      if v258 {
        p15 = v258;
      } else {
        let v259 = (v255 == 7u);
        p15 = v259;
      }
      if p15 {
        p16 = 1u;
        break;
      }
      let v260 = (v255 == 5u);
      if v260 {
        p16 = 8u;
        break;
      }
      p16 = 4u;
      break;
    }
    let v261 = (p16 == 2u);
    if v261 {
      let v262 = 2u * v70;
      p26 = v262;
      loop {
        let v263 = (p26 < v76);
        if !(v263) {
          break;
        }
        p27 = 0u;
        p28 = 0u;
        loop {
          let v264 = (p28 < 2u);
          if !(v264) {
            break;
          }
          let v265 = !p9;
          if v265 {
            let v266 = v81 + p26;
            let v267 = v266 + p28;
            loop {
              if v256 {
                p29 = v256;
              } else {
                let v268 = (v255 == 2u);
                p29 = v268;
              }
              if p29 {
                p31 = 2u;
                break;
              }
              let v269 = (v255 == 6u);
              if v269 {
                p30 = v269;
              } else {
                let v270 = (v255 == 7u);
                p30 = v270;
              }
              if p30 {
                p31 = 1u;
                break;
              }
              let v271 = (v255 == 5u);
              if v271 {
                p31 = 8u;
                break;
              }
              p31 = 4u;
              break;
            }
            loop {
              let v272 = (p31 == 4u);
              if v272 {
                let v273 = v267 * 4u;
                let v274 = v273 >> 2u;
                let v275 = SX[(v274 * 4u) >> 2u];
                p32 = v275;
                break;
              }
              let v276 = (p31 == 2u);
              if v276 {
                let v277 = v267 >> 1u;
                let v278 = v277 * 4u;
                let v279 = v278 >> 2u;
                let v280 = SX[(v279 * 4u) >> 2u];
                let v281 = v267 & 1u;
                let v282 = v281 * 16u;
                let v283 = v282 & 31u;
                let v284 = v280 >> v283;
                let v285 = v284 & 65535u;
                p32 = v285;
                break;
              }
              let v286 = v267 >> 2u;
              let v287 = v286 * 4u;
              let v288 = v287 >> 2u;
              let v289 = SX[(v288 * 4u) >> 2u];
              let v290 = v267 & 3u;
              let v291 = v290 * 8u;
              let v292 = v291 & 31u;
              let v293 = v289 >> v292;
              let v294 = v293 & 255u;
              p32 = v294;
              break;
            }
            loop {
              if v256 {
                loop {
                  let v295 = p32 & 32768u;
                  let v296 = v295 << 16u;
                  let v297 = p32 >> 10u;
                  let v298 = v297 & 31u;
                  let v299 = p32 & 1023u;
                  let v300 = (v298 == 31u);
                  if v300 {
                    let v301 = v296 | 2139095040u;
                    let v302 = v299 << 13u;
                    let v303 = v301 | v302;
                    let v304 = bitcast<f32>(v303);
                    p33 = v304;
                    break;
                  }
                  let v305 = (v298 == 0u);
                  if v305 {
                    let v306 = (v299 == 0u);
                    if v306 {
                      let v307 = bitcast<f32>(v296);
                      p33 = v307;
                      break;
                    }
                    let v308 = f32(v299);
                    let v309 = v308 * 5.9604645E-8f;
                    let v310 = bitcast<u32>(v309);
                    let v311 = v310 | v296;
                    let v312 = bitcast<f32>(v311);
                    p33 = v312;
                    break;
                  }
                  let v313 = v298 + 112u;
                  let v314 = v313 << 23u;
                  let v315 = v296 | v314;
                  let v316 = v299 << 13u;
                  let v317 = v315 | v316;
                  let v318 = bitcast<f32>(v317);
                  p33 = v318;
                  break;
                }
                p34 = p33;
                break;
              }
              let v319 = (v255 == 2u);
              if v319 {
                let v320 = p32 << 16u;
                let v321 = bitcast<f32>(v320);
                p34 = v321;
                break;
              }
              let v322 = bitcast<f32>(p32);
              p34 = v322;
              break;
            }
            let v323 = p34 - p10;
            let v324 = sp[1][2];
            let v325 = (v324 != 0u);
            if v325 {
              let v326 = v323 - v254;
              p35 = v326;
            } else {
              let v327 = exp(v323);
              let v328 = v327 / v253;
              p35 = v328;
            }
            p36 = p35;
          } else {
            p36 = bitcast<f32>(const_bits_7fc00000);
          }
          loop {
            if v256 {
              loop {
                let v329 = bitcast<u32>(p36);
                let v330 = v329 >> 16u;
                let v331 = v330 & 32768u;
                let v332 = v329 & 2147483647u;
                let v333 = (v332 > 2139095040u);
                if v333 {
                  let v334 = v331 | 32256u;
                  p45 = v334;
                  break;
                }
                let v335 = (v332 >= 1199566848u);
                if v335 {
                  let v336 = v331 | 31744u;
                  p45 = v336;
                  break;
                }
                let v337 = (v332 < 855638017u);
                if v337 {
                  p45 = v331;
                  break;
                }
                let v338 = v332 >> 23u;
                let v339 = (v338 < 113u);
                if v339 {
                  let v340 = v332 & 8388607u;
                  let v341 = v340 | 8388608u;
                  let v342 = 126u - v338;
                  let v343 = v342 & 31u;
                  let v344 = v341 >> v343;
                  let v345 = 1u << v343;
                  let v346 = v345 - 1u;
                  let v347 = v341 & v346;
                  let v348 = v342 - 1u;
                  let v349 = v348 & 31u;
                  let v350 = 1u << v349;
                  let v351 = (v347 > v350);
                  if v351 {
                    p43 = v351;
                  } else {
                    let v352 = (v347 == v350);
                    if v352 {
                      let v353 = v344 & 1u;
                      let v354 = (v353 != 0u);
                      p42 = v354;
                    } else {
                      p42 = v352;
                    }
                    p43 = p42;
                  }
                  if p43 {
                    let v355 = v344 + 1u;
                    p44 = v355;
                  } else {
                    p44 = v344;
                  }
                  let v356 = v331 | p44;
                  p45 = v356;
                  break;
                }
                let v357 = v332 & 8388607u;
                let v358 = v338 - 112u;
                let v359 = v358 << 10u;
                let v360 = v357 >> 13u;
                let v361 = v359 | v360;
                let v362 = v357 & 8191u;
                let v363 = (v362 > 4096u);
                if v363 {
                  p40 = v363;
                } else {
                  let v364 = (v362 == 4096u);
                  if v364 {
                    let v365 = v361 & 1u;
                    let v366 = (v365 != 0u);
                    p39 = v366;
                  } else {
                    p39 = v364;
                  }
                  p40 = p39;
                }
                if p40 {
                  let v367 = v361 + 1u;
                  p41 = v367;
                } else {
                  p41 = v361;
                }
                let v368 = v331 | p41;
                p45 = v368;
                break;
              }
              p46 = p45;
              break;
            }
            let v369 = (v255 == 2u);
            if v369 {
              loop {
                let v370 = bitcast<u32>(p36);
                let v371 = v370 & 2139095040u;
                let v372 = (v371 == 2139095040u);
                if v372 {
                  let v373 = v370 & 8388607u;
                  let v374 = (v373 != 0u);
                  p37 = v374;
                } else {
                  p37 = v372;
                }
                if p37 {
                  let v375 = v370 >> 16u;
                  let v376 = v375 | 64u;
                  let v377 = v376 & 65535u;
                  p38 = v377;
                  break;
                }
                let v378 = v370 + 32767u;
                let v379 = v370 >> 16u;
                let v380 = v379 & 1u;
                let v381 = v378 + v380;
                let v382 = v381 >> 16u;
                p38 = v382;
                break;
              }
              p46 = p38;
              break;
            }
            let v383 = bitcast<u32>(p36);
            p46 = v383;
            break;
          }
          let v384 = 16u * p28;
          let v385 = v384 & 31u;
          let v386 = p46 << v385;
          let v387 = p27 | v386;
          continuing {
            let v388 = p28 + 1u;
            p27 = v387;
            p28 = v388;
          }
        }
        let v389 = v84 + p26;
        let v390 = v389 * 2u;
        let v391 = v390 >> 2u;
        SO[(v391 * 4u) >> 2u] = p27;
        continuing {
          let v392 = p26 + 512u;
          p26 = v392;
        }
      }
      break;
    }
    p17 = v70;
    loop {
      let v393 = (p17 < v76);
      if !(v393) {
        break;
      }
      let v394 = !p9;
      if v394 {
        let v395 = p17 * v74;
        let v396 = v81 + v395;
        loop {
          if v256 {
            p18 = v256;
          } else {
            let v397 = (v255 == 2u);
            p18 = v397;
          }
          if p18 {
            p20 = 2u;
            break;
          }
          let v398 = (v255 == 6u);
          if v398 {
            p19 = v398;
          } else {
            let v399 = (v255 == 7u);
            p19 = v399;
          }
          if p19 {
            p20 = 1u;
            break;
          }
          let v400 = (v255 == 5u);
          if v400 {
            p20 = 8u;
            break;
          }
          p20 = 4u;
          break;
        }
        loop {
          let v401 = (p20 == 4u);
          if v401 {
            let v402 = v396 * 4u;
            let v403 = v402 >> 2u;
            let v404 = SX[(v403 * 4u) >> 2u];
            p21 = v404;
            break;
          }
          let v405 = (p20 == 2u);
          if v405 {
            let v406 = v396 >> 1u;
            let v407 = v406 * 4u;
            let v408 = v407 >> 2u;
            let v409 = SX[(v408 * 4u) >> 2u];
            let v410 = v396 & 1u;
            let v411 = v410 * 16u;
            let v412 = v411 & 31u;
            let v413 = v409 >> v412;
            let v414 = v413 & 65535u;
            p21 = v414;
            break;
          }
          let v415 = v396 >> 2u;
          let v416 = v415 * 4u;
          let v417 = v416 >> 2u;
          let v418 = SX[(v417 * 4u) >> 2u];
          let v419 = v396 & 3u;
          let v420 = v419 * 8u;
          let v421 = v420 & 31u;
          let v422 = v418 >> v421;
          let v423 = v422 & 255u;
          p21 = v423;
          break;
        }
        loop {
          if v256 {
            loop {
              let v424 = p21 & 32768u;
              let v425 = v424 << 16u;
              let v426 = p21 >> 10u;
              let v427 = v426 & 31u;
              let v428 = p21 & 1023u;
              let v429 = (v427 == 31u);
              if v429 {
                let v430 = v425 | 2139095040u;
                let v431 = v428 << 13u;
                let v432 = v430 | v431;
                let v433 = bitcast<f32>(v432);
                p22 = v433;
                break;
              }
              let v434 = (v427 == 0u);
              if v434 {
                let v435 = (v428 == 0u);
                if v435 {
                  let v436 = bitcast<f32>(v425);
                  p22 = v436;
                  break;
                }
                let v437 = f32(v428);
                let v438 = v437 * 5.9604645E-8f;
                let v439 = bitcast<u32>(v438);
                let v440 = v439 | v425;
                let v441 = bitcast<f32>(v440);
                p22 = v441;
                break;
              }
              let v442 = v427 + 112u;
              let v443 = v442 << 23u;
              let v444 = v425 | v443;
              let v445 = v428 << 13u;
              let v446 = v444 | v445;
              let v447 = bitcast<f32>(v446);
              p22 = v447;
              break;
            }
            p23 = p22;
            break;
          }
          let v448 = (v255 == 2u);
          if v448 {
            let v449 = p21 << 16u;
            let v450 = bitcast<f32>(v449);
            p23 = v450;
            break;
          }
          let v451 = bitcast<f32>(p21);
          p23 = v451;
          break;
        }
        let v452 = p23 - p10;
        let v453 = sp[1][2];
        let v454 = (v453 != 0u);
        if v454 {
          let v455 = v452 - v254;
          p24 = v455;
        } else {
          let v456 = exp(v452);
          let v457 = v456 / v253;
          p24 = v457;
        }
        p25 = p24;
      } else {
        p25 = bitcast<f32>(const_bits_7fc00000);
      }
      let v458 = p17 * v74;
      let v459 = v84 + v458;
      let v460 = v459 * 4u;
      let v461 = v460 >> 2u;
      let v462 = bitcast<u32>(p25);
      SO[(v461 * 4u) >> 2u] = v462;
      continuing {
        let v463 = p17 + 256u;
        p17 = v463;
      }
    }
    break;
  }
  return;
}
