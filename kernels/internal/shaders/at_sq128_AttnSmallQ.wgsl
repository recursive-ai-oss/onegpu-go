enable subgroups;
diagnostic(off, subgroup_uniformity);

var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> kErfInv: array<f32, 80>;
@group(0) @binding(7) var<uniform> ap: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> AQ: array<u32>;
@group(0) @binding(1) var<storage, read_write> AK: array<u32>;
@group(0) @binding(2) var<storage, read_write> AV: array<u32>;
@group(0) @binding(4) var<storage, read_write> AM: array<u32>;
@group(0) @binding(5) var<storage, read_write> AKL: array<u32>;
@group(0) @binding(6) var<storage, read_write> AS: array<u32>;
var<workgroup> Sc: array<f32, 2048>;
var<workgroup> Red: array<f32, 128>;
var<workgroup> Part: array<f32, 512>;
var<workgroup> BadFlag: atomic<u32>;

@compute @workgroup_size(128, 1, 1)
fn AttnSmallQ(@builtin(workgroup_id) a_AttnSmallQ_gid: vec3<u32>, @builtin(local_invocation_id) a_AttnSmallQ_tid: vec3<u32>, @builtin(subgroup_invocation_id) a_gl_SubgroupInvocationID: u32) {
  var l0_qv: array<f32, 8>;
  var p2: u32;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: f32;
  var p8: u32;
  var p9: u32;
  var p10: f32;
  var p11: u32;
  var p12: u32;
  var p13: f32;
  var p14: f32;
  var p15: f32;
  var p16: f32;
  var p17: u32;
  var p18: f32;
  var p19: u32;
  var p20: u32;
  var p21: bool;
  var p22: bool;
  var p23: u32;
  var p24: u32;
  var p25: f32;
  var p26: f32;
  var p27: f32;
  var p28: bool;
  var p29: bool;
  var p30: u32;
  var p31: u32;
  var p32: f32;
  var p33: f32;
  var p34: f32;
  var p35: bool;
  var p36: bool;
  var p37: u32;
  var p38: u32;
  var p39: f32;
  var p40: f32;
  var p41: f32;
  var p42: bool;
  var p43: bool;
  var p44: u32;
  var p45: u32;
  var p46: f32;
  var p47: f32;
  var p48: f32;
  var p49: f32;
  var p50: f32;
  var p51: f32;
  var p52: f32;
  var p53: f32;
  var p54: f32;
  var p55: f32;
  var p56: u32;
  var p57: f32;
  var p58: f32;
  var p59: u32;
  var p60: bool;
  var p61: f32;
  var p62: bool;
  var p63: bool;
  var p64: f32;
  var p65: bool;
  var p66: bool;
  var p67: u32;
  var p68: u32;
  var p69: f32;
  var p70: f32;
  var p71: f32;
  var p72: bool;
  var p73: bool;
  var p74: u32;
  var p75: u32;
  var p76: f32;
  var p77: f32;
  var p78: f32;
  var v129: bool;
  var v246: bool;
  var v377: bool;
  var v438: bool;
  var v499: bool;
  var v560: bool;
  var v618: u32;
  let v78 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v78;
  let v79 = a_AttnSmallQ_gid;
  let v80 = a_AttnSmallQ_tid;
  loop {
    let v81 = v80[0];
    let v82 = v79[1];
    let v83 = ap[7][3];
    let v84 = v82 * v83;
    let v85 = v79[0];
    let v86 = v84 + v85;
    let v87 = ap[1][0];
    let v88 = v86 % v87;
    let v89 = v86 / v87;
    let v90 = ap[0][2];
    let v91 = v89 % v90;
    let v92 = v89 / v90;
    let v93 = ap[0][1];
    let v94 = v92 % v93;
    let v95 = v92 / v93;
    let v96 = ap[0][0];
    let v97 = v96 >> 8u;
    let v98 = v97 & 255u;
    let v99 = (v95 >= v98);
    if v99 {
      break;
    }
    let v100 = v96 & 3u;
    let v101 = v96 & 4u;
    let v102 = (v101 != 0u);
    let v103 = v96 & 8u;
    let v104 = (v103 != 0u);
    let v105 = v96 & 16u;
    let v106 = (v105 != 0u);
    let v107 = ap[0][3];
    let v108 = v90 / v107;
    let v109 = v91 / v108;
    let v110 = v81 % 16u;
    let v111 = v81 / 16u;
    l0_qv = array<f32, 8>();
    let v112 = ap[2][2];
    let v113 = ap[2][3];
    let v114 = v94 * v113;
    let v115 = v112 + v114;
    let v116 = ap[3][0];
    let v117 = v91 * v116;
    let v118 = v115 + v117;
    let v119 = ap[3][1];
    let v120 = v88 * v119;
    let v121 = v118 + v120;
    let v122 = v110 * 8u;
    let v123 = v121 + v122;
    p2 = 0u;
    loop {
      let v124 = (p2 < 8u);
      if !(v124) {
        break;
      }
      let v125 = v122 + p2;
      let v126 = ap[1][2];
      let v127 = (v125 < v126);
      if v127 {
        let v128 = v123 + p2;
        loop {
          v129 = (v100 == 1u);
          if v129 {
            p72 = v129;
          } else {
            let v130 = (v100 == 2u);
            p72 = v130;
          }
          if p72 {
            p74 = 2u;
            break;
          }
          let v131 = (v100 == 6u);
          if v131 {
            p73 = v131;
          } else {
            let v132 = (v100 == 7u);
            p73 = v132;
          }
          if p73 {
            p74 = 1u;
            break;
          }
          let v133 = (v100 == 5u);
          if v133 {
            p74 = 8u;
            break;
          }
          p74 = 4u;
          break;
        }
        loop {
          let v134 = (p74 == 4u);
          if v134 {
            let v135 = v128 * 4u;
            let v136 = v135 >> 2u;
            let v137 = AQ[(v136 * 4u) >> 2u];
            p75 = v137;
            break;
          }
          let v138 = (p74 == 2u);
          if v138 {
            let v139 = v128 >> 1u;
            let v140 = v139 * 4u;
            let v141 = v140 >> 2u;
            let v142 = AQ[(v141 * 4u) >> 2u];
            let v143 = v128 & 1u;
            let v144 = v143 * 16u;
            let v145 = v144 & 31u;
            let v146 = v142 >> v145;
            let v147 = v146 & 65535u;
            p75 = v147;
            break;
          }
          let v148 = v128 >> 2u;
          let v149 = v148 * 4u;
          let v150 = v149 >> 2u;
          let v151 = AQ[(v150 * 4u) >> 2u];
          let v152 = v128 & 3u;
          let v153 = v152 * 8u;
          let v154 = v153 & 31u;
          let v155 = v151 >> v154;
          let v156 = v155 & 255u;
          p75 = v156;
          break;
        }
        loop {
          if v129 {
            loop {
              let v157 = p75 & 32768u;
              let v158 = v157 << 16u;
              let v159 = p75 >> 10u;
              let v160 = v159 & 31u;
              let v161 = p75 & 1023u;
              let v162 = (v160 == 31u);
              if v162 {
                let v163 = v158 | 2139095040u;
                let v164 = v161 << 13u;
                let v165 = v163 | v164;
                let v166 = bitcast<f32>(v165);
                p76 = v166;
                break;
              }
              let v167 = (v160 == 0u);
              if v167 {
                let v168 = (v161 == 0u);
                if v168 {
                  let v169 = bitcast<f32>(v158);
                  p76 = v169;
                  break;
                }
                let v170 = f32(v161);
                let v171 = v170 * 5.9604645E-8f;
                let v172 = bitcast<u32>(v171);
                let v173 = v172 | v158;
                let v174 = bitcast<f32>(v173);
                p76 = v174;
                break;
              }
              let v175 = v160 + 112u;
              let v176 = v175 << 23u;
              let v177 = v158 | v176;
              let v178 = v161 << 13u;
              let v179 = v177 | v178;
              let v180 = bitcast<f32>(v179);
              p76 = v180;
              break;
            }
            p77 = p76;
            break;
          }
          let v181 = (v100 == 2u);
          if v181 {
            let v182 = p75 << 16u;
            let v183 = bitcast<f32>(v182);
            p77 = v183;
            break;
          }
          let v184 = bitcast<f32>(p75);
          p77 = v184;
          break;
        }
        p78 = p77;
      } else {
        p78 = 0.0f;
      }
      l0_qv[p2] = p78;
      continuing {
        let v185 = p2 + 1u;
        p2 = v185;
      }
    }
    let v186 = ap[7][2];
    let v187 = v95 * v186;
    let v188 = ap[1][1];
    let v189 = v187 + v186;
    let v190 = min(v188, v189);
    if v104 {
      let v191 = ap[2][1];
      let v192 = v191 + v94;
      let v193 = v192 * 4u;
      let v194 = v193 >> 2u;
      let v195 = AKL[(v194 * 4u) >> 2u];
      let v196 = bitcast<i32>(v195);
      let v197 = i32(v188);
      let v198 = clamp(v196, 0i, v197);
      let v199 = u32(v198);
      let v200 = min(v190, v199);
      p3 = v200;
    } else {
      p3 = v190;
    }
    if v106 {
      let v201 = i32(v88);
      let v202 = bitcast<i32>(ap[2][0]);
      let v203 = v201 + v202;
      let v204 = v203 + 1i;
      let v205 = max(v204, 0i);
      let v206 = u32(v205);
      let v207 = min(p3, v206);
      p4 = v207;
    } else {
      p4 = p3;
    }
    let v208 = (p4 > v187);
    if v208 {
      let v209 = p4 - v187;
      p5 = v209;
    } else {
      p5 = 0u;
    }
    let v210 = ap[6][2];
    let v211 = ap[6][3];
    let v212 = v94 * v211;
    let v213 = v210 + v212;
    let v214 = ap[7][0];
    let v215 = v91 * v214;
    let v216 = v213 + v215;
    let v217 = ap[7][1];
    let v218 = v88 * v217;
    let v219 = v216 + v218;
    let v220 = (v81 == 0u);
    if v220 {
      atomicStore(&BadFlag, 0u);
    }
    workgroupBarrier();
    let v221 = p5 + 8u;
    let v222 = v221 - 1u;
    let v223 = v222 / 8u;
    p6 = 0u;
    loop {
      let v224 = (p6 < v223);
      if !(v224) {
        break;
      }
      let v225 = p6 * 8u;
      let v226 = v225 + v111;
      let v227 = (v226 < p5);
      let v228 = v187 + v226;
      if v227 {
        let v229 = ap[3][2];
        let v230 = ap[3][3];
        let v231 = v94 * v230;
        let v232 = v229 + v231;
        let v233 = ap[4][0];
        let v234 = v109 * v233;
        let v235 = v232 + v234;
        let v236 = ap[4][1];
        let v237 = v228 * v236;
        let v238 = v235 + v237;
        let v239 = v238 + v122;
        p55 = 0.0f;
        p56 = 0u;
        loop {
          let v240 = (p56 < 8u);
          if !(v240) {
            break;
          }
          let v241 = v122 + p56;
          let v242 = ap[1][2];
          let v243 = (v241 < v242);
          if v243 {
            let v244 = l0_qv[p56];
            let v245 = v239 + p56;
            loop {
              v246 = (v100 == 1u);
              if v246 {
                p65 = v246;
              } else {
                let v247 = (v100 == 2u);
                p65 = v247;
              }
              if p65 {
                p67 = 2u;
                break;
              }
              let v248 = (v100 == 6u);
              if v248 {
                p66 = v248;
              } else {
                let v249 = (v100 == 7u);
                p66 = v249;
              }
              if p66 {
                p67 = 1u;
                break;
              }
              let v250 = (v100 == 5u);
              if v250 {
                p67 = 8u;
                break;
              }
              p67 = 4u;
              break;
            }
            loop {
              let v251 = (p67 == 4u);
              if v251 {
                let v252 = v245 * 4u;
                let v253 = v252 >> 2u;
                let v254 = AK[(v253 * 4u) >> 2u];
                p68 = v254;
                break;
              }
              let v255 = (p67 == 2u);
              if v255 {
                let v256 = v245 >> 1u;
                let v257 = v256 * 4u;
                let v258 = v257 >> 2u;
                let v259 = AK[(v258 * 4u) >> 2u];
                let v260 = v245 & 1u;
                let v261 = v260 * 16u;
                let v262 = v261 & 31u;
                let v263 = v259 >> v262;
                let v264 = v263 & 65535u;
                p68 = v264;
                break;
              }
              let v265 = v245 >> 2u;
              let v266 = v265 * 4u;
              let v267 = v266 >> 2u;
              let v268 = AK[(v267 * 4u) >> 2u];
              let v269 = v245 & 3u;
              let v270 = v269 * 8u;
              let v271 = v270 & 31u;
              let v272 = v268 >> v271;
              let v273 = v272 & 255u;
              p68 = v273;
              break;
            }
            loop {
              if v246 {
                loop {
                  let v274 = p68 & 32768u;
                  let v275 = v274 << 16u;
                  let v276 = p68 >> 10u;
                  let v277 = v276 & 31u;
                  let v278 = p68 & 1023u;
                  let v279 = (v277 == 31u);
                  if v279 {
                    let v280 = v275 | 2139095040u;
                    let v281 = v278 << 13u;
                    let v282 = v280 | v281;
                    let v283 = bitcast<f32>(v282);
                    p69 = v283;
                    break;
                  }
                  let v284 = (v277 == 0u);
                  if v284 {
                    let v285 = (v278 == 0u);
                    if v285 {
                      let v286 = bitcast<f32>(v275);
                      p69 = v286;
                      break;
                    }
                    let v287 = f32(v278);
                    let v288 = v287 * 5.9604645E-8f;
                    let v289 = bitcast<u32>(v288);
                    let v290 = v289 | v275;
                    let v291 = bitcast<f32>(v290);
                    p69 = v291;
                    break;
                  }
                  let v292 = v277 + 112u;
                  let v293 = v292 << 23u;
                  let v294 = v275 | v293;
                  let v295 = v278 << 13u;
                  let v296 = v294 | v295;
                  let v297 = bitcast<f32>(v296);
                  p69 = v297;
                  break;
                }
                p70 = p69;
                break;
              }
              let v298 = (v100 == 2u);
              if v298 {
                let v299 = p68 << 16u;
                let v300 = bitcast<f32>(v299);
                p70 = v300;
                break;
              }
              let v301 = bitcast<f32>(p68);
              p70 = v301;
              break;
            }
            let v302 = v244 * p70;
            let v303 = p55 + v302;
            p71 = v303;
          } else {
            p71 = p55;
          }
          continuing {
            let v304 = p56 + 1u;
            p55 = p71;
            p56 = v304;
          }
        }
        p57 = p55;
      } else {
        p57 = 0.0f;
      }
      p58 = p57;
      p59 = 1u;
      loop {
        let v305 = (p59 < 16u);
        if !(v305) {
          break;
        }
        let v306 = a_gl_SubgroupInvocationID;
        let v307 = v306 ^ p59;
        let v308 = subgroupShuffle(p58, v307);
        let v309 = p58 + v308;
        continuing {
          let v310 = p59 << 1u;
          p58 = v309;
          p59 = v310;
        }
      }
      let v311 = bitcast<f32>(ap[1][3]);
      let v312 = p58 * v311;
      if v102 {
        p60 = v227;
      } else {
        p60 = v102;
      }
      if p60 {
        let v313 = v219 + v228;
        let v314 = v313 * 4u;
        let v315 = v314 >> 2u;
        let v316 = AM[(v315 * 4u) >> 2u];
        let v317 = bitcast<f32>(v316);
        let v318 = v312 + v317;
        p61 = v318;
      } else {
        p61 = v312;
      }
      if v227 {
        let v319 = bitcast<u32>(p61);
        let v320 = v319 & 2139095040u;
        let v321 = (v320 == 2139095040u);
        if v321 {
          let v322 = v319 & 8388607u;
          let v323 = (v322 != 0u);
          p62 = v323;
        } else {
          p62 = v321;
        }
        if p62 {
          p63 = p62;
        } else {
          let v324 = (v319 == 2139095040u);
          p63 = v324;
        }
        if p63 {
          let v325 = atomicOr(&BadFlag, 1u);
          p64 = bitcast<f32>(const_bits_ff800000);
        } else {
          p64 = p61;
        }
        let v326 = (v110 == 0u);
        if v326 {
          Sc[v226] = p64;
        }
      }
      continuing {
        let v327 = p6 + 1u;
        p6 = v327;
      }
    }
    workgroupBarrier();
    p7 = bitcast<f32>(const_bits_ff800000);
    p8 = v81;
    loop {
      let v328 = (p8 < p5);
      if !(v328) {
        break;
      }
      let v329 = Sc[p8];
      let v330 = max(p7, v329);
      continuing {
        let v331 = p8 + 128u;
        p7 = v330;
        p8 = v331;
      }
    }
    Red[v81] = p7;
    workgroupBarrier();
    p9 = 64u;
    loop {
      let v332 = (p9 > 0u);
      if !(v332) {
        break;
      }
      let v333 = (v81 < p9);
      if v333 {
        let v334 = Red[v81];
        let v335 = v81 + p9;
        let v336 = Red[v335];
        let v337 = max(v334, v336);
        Red[v81] = v337;
      }
      workgroupBarrier();
      continuing {
        let v338 = p9 >> 1u;
        p9 = v338;
      }
    }
    let v339 = Red[0];
    workgroupBarrier();
    p10 = 0.0f;
    p11 = v81;
    loop {
      let v340 = (p11 < p5);
      if !(v340) {
        break;
      }
      let v341 = Sc[p11];
      let v342 = bitcast<u32>(v341);
      let v343 = (v342 != 4286578688u);
      if v343 {
        let v344 = v341 - v339;
        let v345 = exp(v344);
        let v346 = p10 + v345;
        p53 = v346;
        p54 = v345;
      } else {
        p53 = p10;
        p54 = -1.0f;
      }
      Sc[p11] = p54;
      continuing {
        let v347 = p11 + 128u;
        p10 = p53;
        p11 = v347;
      }
    }
    Red[v81] = p10;
    workgroupBarrier();
    p12 = 64u;
    loop {
      let v348 = (p12 > 0u);
      if !(v348) {
        break;
      }
      let v349 = (v81 < p12);
      if v349 {
        let v350 = Red[v81];
        let v351 = v81 + p12;
        let v352 = Red[v351];
        let v353 = v350 + v352;
        Red[v81] = v353;
      }
      workgroupBarrier();
      continuing {
        let v354 = p12 >> 1u;
        p12 = v354;
      }
    }
    let v355 = Red[0];
    let v356 = v81 % 32u;
    let v357 = v81 / 32u;
    p13 = 0.0f;
    p14 = 0.0f;
    p15 = 0.0f;
    p16 = 0.0f;
    p17 = v357;
    loop {
      let v358 = (p17 < p5);
      if !(v358) {
        break;
      }
      let v359 = Sc[p17];
      let v360 = (v359 < 0.0f);
      if v360 {
        p49 = p13;
        p50 = p14;
        p51 = p15;
        p52 = p16;
        continue;
      }
      let v361 = ap[4][2];
      let v362 = ap[4][3];
      let v363 = v94 * v362;
      let v364 = v361 + v363;
      let v365 = ap[5][0];
      let v366 = v109 * v365;
      let v367 = v364 + v366;
      let v368 = v187 + p17;
      let v369 = ap[5][1];
      let v370 = v368 * v369;
      let v371 = v367 + v370;
      let v372 = v356 * 4u;
      let v373 = v371 + v372;
      let v374 = ap[1][2];
      let v375 = (v372 < v374);
      if v375 {
        let v376 = v373 + 0u;
        loop {
          v377 = (v100 == 1u);
          if v377 {
            p21 = v377;
          } else {
            let v378 = (v100 == 2u);
            p21 = v378;
          }
          if p21 {
            p23 = 2u;
            break;
          }
          let v379 = (v100 == 6u);
          if v379 {
            p22 = v379;
          } else {
            let v380 = (v100 == 7u);
            p22 = v380;
          }
          if p22 {
            p23 = 1u;
            break;
          }
          let v381 = (v100 == 5u);
          if v381 {
            p23 = 8u;
            break;
          }
          p23 = 4u;
          break;
        }
        loop {
          let v382 = (p23 == 4u);
          if v382 {
            let v383 = v376 * 4u;
            let v384 = v383 >> 2u;
            let v385 = AV[(v384 * 4u) >> 2u];
            p24 = v385;
            break;
          }
          let v386 = (p23 == 2u);
          if v386 {
            let v387 = v376 >> 1u;
            let v388 = v387 * 4u;
            let v389 = v388 >> 2u;
            let v390 = AV[(v389 * 4u) >> 2u];
            let v391 = v376 & 1u;
            let v392 = v391 * 16u;
            let v393 = v392 & 31u;
            let v394 = v390 >> v393;
            let v395 = v394 & 65535u;
            p24 = v395;
            break;
          }
          let v396 = v376 >> 2u;
          let v397 = v396 * 4u;
          let v398 = v397 >> 2u;
          let v399 = AV[(v398 * 4u) >> 2u];
          let v400 = v376 & 3u;
          let v401 = v400 * 8u;
          let v402 = v401 & 31u;
          let v403 = v399 >> v402;
          let v404 = v403 & 255u;
          p24 = v404;
          break;
        }
        loop {
          if v377 {
            loop {
              let v405 = p24 & 32768u;
              let v406 = v405 << 16u;
              let v407 = p24 >> 10u;
              let v408 = v407 & 31u;
              let v409 = p24 & 1023u;
              let v410 = (v408 == 31u);
              if v410 {
                let v411 = v406 | 2139095040u;
                let v412 = v409 << 13u;
                let v413 = v411 | v412;
                let v414 = bitcast<f32>(v413);
                p25 = v414;
                break;
              }
              let v415 = (v408 == 0u);
              if v415 {
                let v416 = (v409 == 0u);
                if v416 {
                  let v417 = bitcast<f32>(v406);
                  p25 = v417;
                  break;
                }
                let v418 = f32(v409);
                let v419 = v418 * 5.9604645E-8f;
                let v420 = bitcast<u32>(v419);
                let v421 = v420 | v406;
                let v422 = bitcast<f32>(v421);
                p25 = v422;
                break;
              }
              let v423 = v408 + 112u;
              let v424 = v423 << 23u;
              let v425 = v406 | v424;
              let v426 = v409 << 13u;
              let v427 = v425 | v426;
              let v428 = bitcast<f32>(v427);
              p25 = v428;
              break;
            }
            p26 = p25;
            break;
          }
          let v429 = (v100 == 2u);
          if v429 {
            let v430 = p24 << 16u;
            let v431 = bitcast<f32>(v430);
            p26 = v431;
            break;
          }
          let v432 = bitcast<f32>(p24);
          p26 = v432;
          break;
        }
        let v433 = v359 * p26;
        let v434 = p13 + v433;
        p27 = v434;
      } else {
        p27 = p13;
      }
      let v435 = v372 + 1u;
      let v436 = (v435 < v374);
      if v436 {
        let v437 = v373 + 1u;
        loop {
          v438 = (v100 == 1u);
          if v438 {
            p28 = v438;
          } else {
            let v439 = (v100 == 2u);
            p28 = v439;
          }
          if p28 {
            p30 = 2u;
            break;
          }
          let v440 = (v100 == 6u);
          if v440 {
            p29 = v440;
          } else {
            let v441 = (v100 == 7u);
            p29 = v441;
          }
          if p29 {
            p30 = 1u;
            break;
          }
          let v442 = (v100 == 5u);
          if v442 {
            p30 = 8u;
            break;
          }
          p30 = 4u;
          break;
        }
        loop {
          let v443 = (p30 == 4u);
          if v443 {
            let v444 = v437 * 4u;
            let v445 = v444 >> 2u;
            let v446 = AV[(v445 * 4u) >> 2u];
            p31 = v446;
            break;
          }
          let v447 = (p30 == 2u);
          if v447 {
            let v448 = v437 >> 1u;
            let v449 = v448 * 4u;
            let v450 = v449 >> 2u;
            let v451 = AV[(v450 * 4u) >> 2u];
            let v452 = v437 & 1u;
            let v453 = v452 * 16u;
            let v454 = v453 & 31u;
            let v455 = v451 >> v454;
            let v456 = v455 & 65535u;
            p31 = v456;
            break;
          }
          let v457 = v437 >> 2u;
          let v458 = v457 * 4u;
          let v459 = v458 >> 2u;
          let v460 = AV[(v459 * 4u) >> 2u];
          let v461 = v437 & 3u;
          let v462 = v461 * 8u;
          let v463 = v462 & 31u;
          let v464 = v460 >> v463;
          let v465 = v464 & 255u;
          p31 = v465;
          break;
        }
        loop {
          if v438 {
            loop {
              let v466 = p31 & 32768u;
              let v467 = v466 << 16u;
              let v468 = p31 >> 10u;
              let v469 = v468 & 31u;
              let v470 = p31 & 1023u;
              let v471 = (v469 == 31u);
              if v471 {
                let v472 = v467 | 2139095040u;
                let v473 = v470 << 13u;
                let v474 = v472 | v473;
                let v475 = bitcast<f32>(v474);
                p32 = v475;
                break;
              }
              let v476 = (v469 == 0u);
              if v476 {
                let v477 = (v470 == 0u);
                if v477 {
                  let v478 = bitcast<f32>(v467);
                  p32 = v478;
                  break;
                }
                let v479 = f32(v470);
                let v480 = v479 * 5.9604645E-8f;
                let v481 = bitcast<u32>(v480);
                let v482 = v481 | v467;
                let v483 = bitcast<f32>(v482);
                p32 = v483;
                break;
              }
              let v484 = v469 + 112u;
              let v485 = v484 << 23u;
              let v486 = v467 | v485;
              let v487 = v470 << 13u;
              let v488 = v486 | v487;
              let v489 = bitcast<f32>(v488);
              p32 = v489;
              break;
            }
            p33 = p32;
            break;
          }
          let v490 = (v100 == 2u);
          if v490 {
            let v491 = p31 << 16u;
            let v492 = bitcast<f32>(v491);
            p33 = v492;
            break;
          }
          let v493 = bitcast<f32>(p31);
          p33 = v493;
          break;
        }
        let v494 = v359 * p33;
        let v495 = p14 + v494;
        p34 = v495;
      } else {
        p34 = p14;
      }
      let v496 = v372 + 2u;
      let v497 = (v496 < v374);
      if v497 {
        let v498 = v373 + 2u;
        loop {
          v499 = (v100 == 1u);
          if v499 {
            p35 = v499;
          } else {
            let v500 = (v100 == 2u);
            p35 = v500;
          }
          if p35 {
            p37 = 2u;
            break;
          }
          let v501 = (v100 == 6u);
          if v501 {
            p36 = v501;
          } else {
            let v502 = (v100 == 7u);
            p36 = v502;
          }
          if p36 {
            p37 = 1u;
            break;
          }
          let v503 = (v100 == 5u);
          if v503 {
            p37 = 8u;
            break;
          }
          p37 = 4u;
          break;
        }
        loop {
          let v504 = (p37 == 4u);
          if v504 {
            let v505 = v498 * 4u;
            let v506 = v505 >> 2u;
            let v507 = AV[(v506 * 4u) >> 2u];
            p38 = v507;
            break;
          }
          let v508 = (p37 == 2u);
          if v508 {
            let v509 = v498 >> 1u;
            let v510 = v509 * 4u;
            let v511 = v510 >> 2u;
            let v512 = AV[(v511 * 4u) >> 2u];
            let v513 = v498 & 1u;
            let v514 = v513 * 16u;
            let v515 = v514 & 31u;
            let v516 = v512 >> v515;
            let v517 = v516 & 65535u;
            p38 = v517;
            break;
          }
          let v518 = v498 >> 2u;
          let v519 = v518 * 4u;
          let v520 = v519 >> 2u;
          let v521 = AV[(v520 * 4u) >> 2u];
          let v522 = v498 & 3u;
          let v523 = v522 * 8u;
          let v524 = v523 & 31u;
          let v525 = v521 >> v524;
          let v526 = v525 & 255u;
          p38 = v526;
          break;
        }
        loop {
          if v499 {
            loop {
              let v527 = p38 & 32768u;
              let v528 = v527 << 16u;
              let v529 = p38 >> 10u;
              let v530 = v529 & 31u;
              let v531 = p38 & 1023u;
              let v532 = (v530 == 31u);
              if v532 {
                let v533 = v528 | 2139095040u;
                let v534 = v531 << 13u;
                let v535 = v533 | v534;
                let v536 = bitcast<f32>(v535);
                p39 = v536;
                break;
              }
              let v537 = (v530 == 0u);
              if v537 {
                let v538 = (v531 == 0u);
                if v538 {
                  let v539 = bitcast<f32>(v528);
                  p39 = v539;
                  break;
                }
                let v540 = f32(v531);
                let v541 = v540 * 5.9604645E-8f;
                let v542 = bitcast<u32>(v541);
                let v543 = v542 | v528;
                let v544 = bitcast<f32>(v543);
                p39 = v544;
                break;
              }
              let v545 = v530 + 112u;
              let v546 = v545 << 23u;
              let v547 = v528 | v546;
              let v548 = v531 << 13u;
              let v549 = v547 | v548;
              let v550 = bitcast<f32>(v549);
              p39 = v550;
              break;
            }
            p40 = p39;
            break;
          }
          let v551 = (v100 == 2u);
          if v551 {
            let v552 = p38 << 16u;
            let v553 = bitcast<f32>(v552);
            p40 = v553;
            break;
          }
          let v554 = bitcast<f32>(p38);
          p40 = v554;
          break;
        }
        let v555 = v359 * p40;
        let v556 = p15 + v555;
        p41 = v556;
      } else {
        p41 = p15;
      }
      let v557 = v372 + 3u;
      let v558 = (v557 < v374);
      if v558 {
        let v559 = v373 + 3u;
        loop {
          v560 = (v100 == 1u);
          if v560 {
            p42 = v560;
          } else {
            let v561 = (v100 == 2u);
            p42 = v561;
          }
          if p42 {
            p44 = 2u;
            break;
          }
          let v562 = (v100 == 6u);
          if v562 {
            p43 = v562;
          } else {
            let v563 = (v100 == 7u);
            p43 = v563;
          }
          if p43 {
            p44 = 1u;
            break;
          }
          let v564 = (v100 == 5u);
          if v564 {
            p44 = 8u;
            break;
          }
          p44 = 4u;
          break;
        }
        loop {
          let v565 = (p44 == 4u);
          if v565 {
            let v566 = v559 * 4u;
            let v567 = v566 >> 2u;
            let v568 = AV[(v567 * 4u) >> 2u];
            p45 = v568;
            break;
          }
          let v569 = (p44 == 2u);
          if v569 {
            let v570 = v559 >> 1u;
            let v571 = v570 * 4u;
            let v572 = v571 >> 2u;
            let v573 = AV[(v572 * 4u) >> 2u];
            let v574 = v559 & 1u;
            let v575 = v574 * 16u;
            let v576 = v575 & 31u;
            let v577 = v573 >> v576;
            let v578 = v577 & 65535u;
            p45 = v578;
            break;
          }
          let v579 = v559 >> 2u;
          let v580 = v579 * 4u;
          let v581 = v580 >> 2u;
          let v582 = AV[(v581 * 4u) >> 2u];
          let v583 = v559 & 3u;
          let v584 = v583 * 8u;
          let v585 = v584 & 31u;
          let v586 = v582 >> v585;
          let v587 = v586 & 255u;
          p45 = v587;
          break;
        }
        loop {
          if v560 {
            loop {
              let v588 = p45 & 32768u;
              let v589 = v588 << 16u;
              let v590 = p45 >> 10u;
              let v591 = v590 & 31u;
              let v592 = p45 & 1023u;
              let v593 = (v591 == 31u);
              if v593 {
                let v594 = v589 | 2139095040u;
                let v595 = v592 << 13u;
                let v596 = v594 | v595;
                let v597 = bitcast<f32>(v596);
                p46 = v597;
                break;
              }
              let v598 = (v591 == 0u);
              if v598 {
                let v599 = (v592 == 0u);
                if v599 {
                  let v600 = bitcast<f32>(v589);
                  p46 = v600;
                  break;
                }
                let v601 = f32(v592);
                let v602 = v601 * 5.9604645E-8f;
                let v603 = bitcast<u32>(v602);
                let v604 = v603 | v589;
                let v605 = bitcast<f32>(v604);
                p46 = v605;
                break;
              }
              let v606 = v591 + 112u;
              let v607 = v606 << 23u;
              let v608 = v589 | v607;
              let v609 = v592 << 13u;
              let v610 = v608 | v609;
              let v611 = bitcast<f32>(v610);
              p46 = v611;
              break;
            }
            p47 = p46;
            break;
          }
          let v612 = (v100 == 2u);
          if v612 {
            let v613 = p45 << 16u;
            let v614 = bitcast<f32>(v613);
            p47 = v614;
            break;
          }
          let v615 = bitcast<f32>(p45);
          p47 = v615;
          break;
        }
        let v616 = v359 * p47;
        let v617 = p16 + v616;
        p48 = v617;
      } else {
        p48 = p16;
      }
      p49 = p27;
      p50 = p34;
      p51 = p41;
      p52 = p48;
      continuing {
        v618 = p17 + 4u;
        p13 = p49;
        p14 = p50;
        p15 = p51;
        p16 = p52;
        p17 = v618;
      }
    }
    let v619 = v357 * 128u;
    let v620 = v356 * 4u;
    let v621 = v619 + v620;
    Part[v621] = p13;
    let v622 = v621 + 1u;
    Part[v622] = p14;
    let v623 = v621 + 2u;
    Part[v623] = p15;
    let v624 = v621 + 3u;
    Part[v624] = p16;
    workgroupBarrier();
    let v625 = v95 * v93;
    let v626 = v625 * v90;
    let v627 = v94 * v90;
    let v628 = v626 + v627;
    let v629 = v628 + v91;
    let v630 = v629 * v87;
    let v631 = v630 + v88;
    let v632 = ap[1][2];
    let v633 = v632 + 2u;
    let v634 = v631 * v633;
    let v635 = (v81 < v632);
    if v635 {
      p18 = 0.0f;
      p19 = 0u;
      loop {
        let v636 = (p19 < 4u);
        if !(v636) {
          break;
        }
        let v637 = p19 * 128u;
        let v638 = v637 + v81;
        let v639 = Part[v638];
        let v640 = p18 + v639;
        continuing {
          let v641 = p19 + 1u;
          p18 = v640;
          p19 = v641;
        }
      }
      let v642 = v634 + 2u;
      let v643 = v642 + v81;
      let v644 = v643 * 4u;
      let v645 = v644 >> 2u;
      let v646 = bitcast<u32>(p18);
      AS[(v645 * 4u) >> 2u] = v646;
    }
    if v220 {
      let v647 = v634 * 4u;
      let v648 = v647 >> 2u;
      let v649 = atomicLoad(&BadFlag);
      let v650 = (v649 != 0u);
      if v650 {
        p20 = 2143289344u;
      } else {
        let v651 = bitcast<u32>(v339);
        p20 = v651;
      }
      AS[(v648 * 4u) >> 2u] = p20;
      let v652 = v634 + 1u;
      let v653 = v652 * 4u;
      let v654 = v653 >> 2u;
      let v655 = bitcast<u32>(v355);
      AS[(v654 * 4u) >> 2u] = v655;
    }
    break;
  }
  return;
}
