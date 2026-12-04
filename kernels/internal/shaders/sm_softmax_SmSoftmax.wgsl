var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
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
  var v88: bool;
  var v185: bool;
  var v255: bool;
  let v62 = a_SmSoftmax_gid;
  let v63 = a_SmSoftmax_tid;
  loop {
    let v64 = v62[1];
    let v65 = sp[1][3];
    let v66 = v64 * v65;
    let v67 = v62[0];
    let v68 = v66 + v67;
    let v69 = v63[0];
    let v70 = sp[0][3];
    let v71 = (v68 >= v70);
    if v71 {
      break;
    }
    let v72 = sp[0][1];
    let v73 = sp[1][1];
    let v74 = v68 / v73;
    let v75 = sp[1][0];
    let v76 = v74 * v75;
    let v77 = v76 * v73;
    let v78 = v72 + v77;
    let v79 = v68 % v73;
    let v80 = v78 + v79;
    let v81 = sp[0][2];
    let v82 = v81 + v77;
    let v83 = v82 + v79;
    p1 = bitcast<f32>(const_bits_ff800000);
    p2 = v69;
    loop {
      let v84 = (p2 < v75);
      if !(v84) {
        break;
      }
      let v85 = sp[0][0];
      let v86 = p2 * v73;
      let v87 = v80 + v86;
      loop {
        v88 = (v85 == 1u);
        if v88 {
          p53 = v88;
        } else {
          let v89 = (v85 == 2u);
          p53 = v89;
        }
        if p53 {
          p55 = 2u;
          break;
        }
        let v90 = (v85 == 6u);
        if v90 {
          p54 = v90;
        } else {
          let v91 = (v85 == 7u);
          p54 = v91;
        }
        if p54 {
          p55 = 1u;
          break;
        }
        let v92 = (v85 == 5u);
        if v92 {
          p55 = 8u;
          break;
        }
        p55 = 4u;
        break;
      }
      loop {
        let v93 = (p55 == 4u);
        if v93 {
          let v94 = v87 * 4u;
          let v95 = v94 >> 2u;
          let v96 = SX[(v95 * 4u) >> 2u];
          p56 = v96;
          break;
        }
        let v97 = (p55 == 2u);
        if v97 {
          let v98 = v87 >> 1u;
          let v99 = v98 * 4u;
          let v100 = v99 >> 2u;
          let v101 = SX[(v100 * 4u) >> 2u];
          let v102 = v87 & 1u;
          let v103 = v102 * 16u;
          let v104 = v103 & 31u;
          let v105 = v101 >> v104;
          let v106 = v105 & 65535u;
          p56 = v106;
          break;
        }
        let v107 = v87 >> 2u;
        let v108 = v107 * 4u;
        let v109 = v108 >> 2u;
        let v110 = SX[(v109 * 4u) >> 2u];
        let v111 = v87 & 3u;
        let v112 = v111 * 8u;
        let v113 = v112 & 31u;
        let v114 = v110 >> v113;
        let v115 = v114 & 255u;
        p56 = v115;
        break;
      }
      loop {
        if v88 {
          loop {
            let v116 = p56 & 32768u;
            let v117 = v116 << 16u;
            let v118 = p56 >> 10u;
            let v119 = v118 & 31u;
            let v120 = p56 & 1023u;
            let v121 = (v119 == 31u);
            if v121 {
              let v122 = v117 | 2139095040u;
              let v123 = v120 << 13u;
              let v124 = v122 | v123;
              let v125 = bitcast<f32>(v124);
              p57 = v125;
              break;
            }
            let v126 = (v119 == 0u);
            if v126 {
              let v127 = (v120 == 0u);
              if v127 {
                let v128 = bitcast<f32>(v117);
                p57 = v128;
                break;
              }
              let v129 = f32(v120);
              let v130 = v129 * 5.9604645E-8f;
              let v131 = bitcast<u32>(v130);
              let v132 = v131 | v117;
              let v133 = bitcast<f32>(v132);
              p57 = v133;
              break;
            }
            let v134 = v119 + 112u;
            let v135 = v134 << 23u;
            let v136 = v117 | v135;
            let v137 = v120 << 13u;
            let v138 = v136 | v137;
            let v139 = bitcast<f32>(v138);
            p57 = v139;
            break;
          }
          p58 = p57;
          break;
        }
        let v140 = (v85 == 2u);
        if v140 {
          let v141 = p56 << 16u;
          let v142 = bitcast<f32>(v141);
          p58 = v142;
          break;
        }
        let v143 = bitcast<f32>(p56);
        p58 = v143;
        break;
      }
      let v144 = bitcast<u32>(p1);
      let v145 = v144 & 2139095040u;
      let v146 = (v145 == 2139095040u);
      if v146 {
        let v147 = v144 & 8388607u;
        let v148 = (v147 != 0u);
        p59 = v148;
      } else {
        p59 = v146;
      }
      if p59 {
        p62 = p1;
      } else {
        let v149 = bitcast<u32>(p58);
        let v150 = v149 & 2139095040u;
        let v151 = (v150 == 2139095040u);
        if v151 {
          let v152 = v149 & 8388607u;
          let v153 = (v152 != 0u);
          p60 = v153;
        } else {
          p60 = v151;
        }
        if p60 {
          p61 = p58;
        } else {
          let v154 = max(p1, p58);
          p61 = v154;
        }
        p62 = p61;
      }
      continuing {
        let v155 = p2 + 256u;
        p1 = p62;
        p2 = v155;
      }
    }
    ssh[v69] = p1;
    workgroupBarrier();
    p3 = 128u;
    loop {
      let v156 = (p3 > 0u);
      if !(v156) {
        break;
      }
      let v157 = (v69 < p3);
      if v157 {
        let v158 = ssh[v69];
        let v159 = v69 + p3;
        let v160 = ssh[v159];
        let v161 = bitcast<u32>(v158);
        let v162 = v161 & 2139095040u;
        let v163 = (v162 == 2139095040u);
        if v163 {
          let v164 = v161 & 8388607u;
          let v165 = (v164 != 0u);
          p4 = v165;
        } else {
          p4 = v163;
        }
        if p4 {
          p7 = v158;
        } else {
          let v166 = bitcast<u32>(v160);
          let v167 = v166 & 2139095040u;
          let v168 = (v167 == 2139095040u);
          if v168 {
            let v169 = v166 & 8388607u;
            let v170 = (v169 != 0u);
            p5 = v170;
          } else {
            p5 = v168;
          }
          if p5 {
            p6 = v160;
          } else {
            let v171 = max(v158, v160);
            p6 = v171;
          }
          p7 = p6;
        }
        ssh[v69] = p7;
      }
      workgroupBarrier();
      continuing {
        let v172 = p3 >> 1u;
        p3 = v172;
      }
    }
    let v173 = ssh[0];
    workgroupBarrier();
    let v174 = bitcast<u32>(v173);
    let v175 = v174 & 2139095040u;
    let v176 = (v175 == 2139095040u);
    if v176 {
      let v177 = v174 & 8388607u;
      let v178 = (v177 != 0u);
      p8 = v178;
    } else {
      p8 = v176;
    }
    if p8 {
      p9 = p8;
    } else {
      let v179 = v174 & 2147483647u;
      let v180 = (v179 == 2139095040u);
      p9 = v180;
    }
    if p9 {
      p10 = 0.0f;
    } else {
      p10 = v173;
    }
    p11 = 0.0f;
    p12 = v69;
    loop {
      let v181 = (p12 < v75);
      if !(v181) {
        break;
      }
      let v182 = sp[0][0];
      let v183 = p12 * v73;
      let v184 = v80 + v183;
      loop {
        v185 = (v182 == 1u);
        if v185 {
          p47 = v185;
        } else {
          let v186 = (v182 == 2u);
          p47 = v186;
        }
        if p47 {
          p49 = 2u;
          break;
        }
        let v187 = (v182 == 6u);
        if v187 {
          p48 = v187;
        } else {
          let v188 = (v182 == 7u);
          p48 = v188;
        }
        if p48 {
          p49 = 1u;
          break;
        }
        let v189 = (v182 == 5u);
        if v189 {
          p49 = 8u;
          break;
        }
        p49 = 4u;
        break;
      }
      loop {
        let v190 = (p49 == 4u);
        if v190 {
          let v191 = v184 * 4u;
          let v192 = v191 >> 2u;
          let v193 = SX[(v192 * 4u) >> 2u];
          p50 = v193;
          break;
        }
        let v194 = (p49 == 2u);
        if v194 {
          let v195 = v184 >> 1u;
          let v196 = v195 * 4u;
          let v197 = v196 >> 2u;
          let v198 = SX[(v197 * 4u) >> 2u];
          let v199 = v184 & 1u;
          let v200 = v199 * 16u;
          let v201 = v200 & 31u;
          let v202 = v198 >> v201;
          let v203 = v202 & 65535u;
          p50 = v203;
          break;
        }
        let v204 = v184 >> 2u;
        let v205 = v204 * 4u;
        let v206 = v205 >> 2u;
        let v207 = SX[(v206 * 4u) >> 2u];
        let v208 = v184 & 3u;
        let v209 = v208 * 8u;
        let v210 = v209 & 31u;
        let v211 = v207 >> v210;
        let v212 = v211 & 255u;
        p50 = v212;
        break;
      }
      loop {
        if v185 {
          loop {
            let v213 = p50 & 32768u;
            let v214 = v213 << 16u;
            let v215 = p50 >> 10u;
            let v216 = v215 & 31u;
            let v217 = p50 & 1023u;
            let v218 = (v216 == 31u);
            if v218 {
              let v219 = v214 | 2139095040u;
              let v220 = v217 << 13u;
              let v221 = v219 | v220;
              let v222 = bitcast<f32>(v221);
              p51 = v222;
              break;
            }
            let v223 = (v216 == 0u);
            if v223 {
              let v224 = (v217 == 0u);
              if v224 {
                let v225 = bitcast<f32>(v214);
                p51 = v225;
                break;
              }
              let v226 = f32(v217);
              let v227 = v226 * 5.9604645E-8f;
              let v228 = bitcast<u32>(v227);
              let v229 = v228 | v214;
              let v230 = bitcast<f32>(v229);
              p51 = v230;
              break;
            }
            let v231 = v216 + 112u;
            let v232 = v231 << 23u;
            let v233 = v214 | v232;
            let v234 = v217 << 13u;
            let v235 = v233 | v234;
            let v236 = bitcast<f32>(v235);
            p51 = v236;
            break;
          }
          p52 = p51;
          break;
        }
        let v237 = (v182 == 2u);
        if v237 {
          let v238 = p50 << 16u;
          let v239 = bitcast<f32>(v238);
          p52 = v239;
          break;
        }
        let v240 = bitcast<f32>(p50);
        p52 = v240;
        break;
      }
      let v241 = p52 - p10;
      let v242 = exp(v241);
      let v243 = p11 + v242;
      continuing {
        let v244 = p12 + 256u;
        p11 = v243;
        p12 = v244;
      }
    }
    ssh[v69] = p11;
    workgroupBarrier();
    p13 = 128u;
    loop {
      let v245 = (p13 > 0u);
      if !(v245) {
        break;
      }
      let v246 = (v69 < p13);
      if v246 {
        let v247 = ssh[v69];
        let v248 = v69 + p13;
        let v249 = ssh[v248];
        let v250 = v247 + v249;
        ssh[v69] = v250;
      }
      workgroupBarrier();
      continuing {
        let v251 = p13 >> 1u;
        p13 = v251;
      }
    }
    let v252 = ssh[0];
    workgroupBarrier();
    let v253 = log(v252);
    let v254 = sp[0][0];
    loop {
      v255 = (v254 == 1u);
      if v255 {
        p14 = v255;
      } else {
        let v256 = (v254 == 2u);
        p14 = v256;
      }
      if p14 {
        p16 = 2u;
        break;
      }
      let v257 = (v254 == 6u);
      if v257 {
        p15 = v257;
      } else {
        let v258 = (v254 == 7u);
        p15 = v258;
      }
      if p15 {
        p16 = 1u;
        break;
      }
      let v259 = (v254 == 5u);
      if v259 {
        p16 = 8u;
        break;
      }
      p16 = 4u;
      break;
    }
    let v260 = (p16 == 2u);
    if v260 {
      let v261 = 2u * v69;
      p26 = v261;
      loop {
        let v262 = (p26 < v75);
        if !(v262) {
          break;
        }
        p27 = 0u;
        p28 = 0u;
        loop {
          let v263 = (p28 < 2u);
          if !(v263) {
            break;
          }
          let v264 = !p9;
          if v264 {
            let v265 = v80 + p26;
            let v266 = v265 + p28;
            loop {
              if v255 {
                p29 = v255;
              } else {
                let v267 = (v254 == 2u);
                p29 = v267;
              }
              if p29 {
                p31 = 2u;
                break;
              }
              let v268 = (v254 == 6u);
              if v268 {
                p30 = v268;
              } else {
                let v269 = (v254 == 7u);
                p30 = v269;
              }
              if p30 {
                p31 = 1u;
                break;
              }
              let v270 = (v254 == 5u);
              if v270 {
                p31 = 8u;
                break;
              }
              p31 = 4u;
              break;
            }
            loop {
              let v271 = (p31 == 4u);
              if v271 {
                let v272 = v266 * 4u;
                let v273 = v272 >> 2u;
                let v274 = SX[(v273 * 4u) >> 2u];
                p32 = v274;
                break;
              }
              let v275 = (p31 == 2u);
              if v275 {
                let v276 = v266 >> 1u;
                let v277 = v276 * 4u;
                let v278 = v277 >> 2u;
                let v279 = SX[(v278 * 4u) >> 2u];
                let v280 = v266 & 1u;
                let v281 = v280 * 16u;
                let v282 = v281 & 31u;
                let v283 = v279 >> v282;
                let v284 = v283 & 65535u;
                p32 = v284;
                break;
              }
              let v285 = v266 >> 2u;
              let v286 = v285 * 4u;
              let v287 = v286 >> 2u;
              let v288 = SX[(v287 * 4u) >> 2u];
              let v289 = v266 & 3u;
              let v290 = v289 * 8u;
              let v291 = v290 & 31u;
              let v292 = v288 >> v291;
              let v293 = v292 & 255u;
              p32 = v293;
              break;
            }
            loop {
              if v255 {
                loop {
                  let v294 = p32 & 32768u;
                  let v295 = v294 << 16u;
                  let v296 = p32 >> 10u;
                  let v297 = v296 & 31u;
                  let v298 = p32 & 1023u;
                  let v299 = (v297 == 31u);
                  if v299 {
                    let v300 = v295 | 2139095040u;
                    let v301 = v298 << 13u;
                    let v302 = v300 | v301;
                    let v303 = bitcast<f32>(v302);
                    p33 = v303;
                    break;
                  }
                  let v304 = (v297 == 0u);
                  if v304 {
                    let v305 = (v298 == 0u);
                    if v305 {
                      let v306 = bitcast<f32>(v295);
                      p33 = v306;
                      break;
                    }
                    let v307 = f32(v298);
                    let v308 = v307 * 5.9604645E-8f;
                    let v309 = bitcast<u32>(v308);
                    let v310 = v309 | v295;
                    let v311 = bitcast<f32>(v310);
                    p33 = v311;
                    break;
                  }
                  let v312 = v297 + 112u;
                  let v313 = v312 << 23u;
                  let v314 = v295 | v313;
                  let v315 = v298 << 13u;
                  let v316 = v314 | v315;
                  let v317 = bitcast<f32>(v316);
                  p33 = v317;
                  break;
                }
                p34 = p33;
                break;
              }
              let v318 = (v254 == 2u);
              if v318 {
                let v319 = p32 << 16u;
                let v320 = bitcast<f32>(v319);
                p34 = v320;
                break;
              }
              let v321 = bitcast<f32>(p32);
              p34 = v321;
              break;
            }
            let v322 = p34 - p10;
            let v323 = sp[1][2];
            let v324 = (v323 != 0u);
            if v324 {
              let v325 = v322 - v253;
              p35 = v325;
            } else {
              let v326 = exp(v322);
              let v327 = v326 / v252;
              p35 = v327;
            }
            p36 = p35;
          } else {
            p36 = bitcast<f32>(const_bits_7fc00000);
          }
          loop {
            if v255 {
              loop {
                let v328 = bitcast<u32>(p36);
                let v329 = v328 >> 16u;
                let v330 = v329 & 32768u;
                let v331 = v328 & 2147483647u;
                let v332 = (v331 > 2139095040u);
                if v332 {
                  let v333 = v330 | 32256u;
                  p45 = v333;
                  break;
                }
                let v334 = (v331 >= 1199566848u);
                if v334 {
                  let v335 = v330 | 31744u;
                  p45 = v335;
                  break;
                }
                let v336 = (v331 < 855638017u);
                if v336 {
                  p45 = v330;
                  break;
                }
                let v337 = v331 >> 23u;
                let v338 = (v337 < 113u);
                if v338 {
                  let v339 = v331 & 8388607u;
                  let v340 = v339 | 8388608u;
                  let v341 = 126u - v337;
                  let v342 = v341 & 31u;
                  let v343 = v340 >> v342;
                  let v344 = 1u << v342;
                  let v345 = v344 - 1u;
                  let v346 = v340 & v345;
                  let v347 = v341 - 1u;
                  let v348 = v347 & 31u;
                  let v349 = 1u << v348;
                  let v350 = (v346 > v349);
                  if v350 {
                    p43 = v350;
                  } else {
                    let v351 = (v346 == v349);
                    if v351 {
                      let v352 = v343 & 1u;
                      let v353 = (v352 != 0u);
                      p42 = v353;
                    } else {
                      p42 = v351;
                    }
                    p43 = p42;
                  }
                  if p43 {
                    let v354 = v343 + 1u;
                    p44 = v354;
                  } else {
                    p44 = v343;
                  }
                  let v355 = v330 | p44;
                  p45 = v355;
                  break;
                }
                let v356 = v331 & 8388607u;
                let v357 = v337 - 112u;
                let v358 = v357 << 10u;
                let v359 = v356 >> 13u;
                let v360 = v358 | v359;
                let v361 = v356 & 8191u;
                let v362 = (v361 > 4096u);
                if v362 {
                  p40 = v362;
                } else {
                  let v363 = (v361 == 4096u);
                  if v363 {
                    let v364 = v360 & 1u;
                    let v365 = (v364 != 0u);
                    p39 = v365;
                  } else {
                    p39 = v363;
                  }
                  p40 = p39;
                }
                if p40 {
                  let v366 = v360 + 1u;
                  p41 = v366;
                } else {
                  p41 = v360;
                }
                let v367 = v330 | p41;
                p45 = v367;
                break;
              }
              p46 = p45;
              break;
            }
            let v368 = (v254 == 2u);
            if v368 {
              loop {
                let v369 = bitcast<u32>(p36);
                let v370 = v369 & 2139095040u;
                let v371 = (v370 == 2139095040u);
                if v371 {
                  let v372 = v369 & 8388607u;
                  let v373 = (v372 != 0u);
                  p37 = v373;
                } else {
                  p37 = v371;
                }
                if p37 {
                  let v374 = v369 >> 16u;
                  let v375 = v374 | 64u;
                  let v376 = v375 & 65535u;
                  p38 = v376;
                  break;
                }
                let v377 = v369 + 32767u;
                let v378 = v369 >> 16u;
                let v379 = v378 & 1u;
                let v380 = v377 + v379;
                let v381 = v380 >> 16u;
                p38 = v381;
                break;
              }
              p46 = p38;
              break;
            }
            let v382 = bitcast<u32>(p36);
            p46 = v382;
            break;
          }
          let v383 = 16u * p28;
          let v384 = v383 & 31u;
          let v385 = p46 << v384;
          let v386 = p27 | v385;
          continuing {
            let v387 = p28 + 1u;
            p27 = v386;
            p28 = v387;
          }
        }
        let v388 = v83 + p26;
        let v389 = v388 * 2u;
        let v390 = v389 >> 2u;
        SO[(v390 * 4u) >> 2u] = p27;
        continuing {
          let v391 = p26 + 512u;
          p26 = v391;
        }
      }
      break;
    }
    p17 = v69;
    loop {
      let v392 = (p17 < v75);
      if !(v392) {
        break;
      }
      let v393 = !p9;
      if v393 {
        let v394 = p17 * v73;
        let v395 = v80 + v394;
        loop {
          if v255 {
            p18 = v255;
          } else {
            let v396 = (v254 == 2u);
            p18 = v396;
          }
          if p18 {
            p20 = 2u;
            break;
          }
          let v397 = (v254 == 6u);
          if v397 {
            p19 = v397;
          } else {
            let v398 = (v254 == 7u);
            p19 = v398;
          }
          if p19 {
            p20 = 1u;
            break;
          }
          let v399 = (v254 == 5u);
          if v399 {
            p20 = 8u;
            break;
          }
          p20 = 4u;
          break;
        }
        loop {
          let v400 = (p20 == 4u);
          if v400 {
            let v401 = v395 * 4u;
            let v402 = v401 >> 2u;
            let v403 = SX[(v402 * 4u) >> 2u];
            p21 = v403;
            break;
          }
          let v404 = (p20 == 2u);
          if v404 {
            let v405 = v395 >> 1u;
            let v406 = v405 * 4u;
            let v407 = v406 >> 2u;
            let v408 = SX[(v407 * 4u) >> 2u];
            let v409 = v395 & 1u;
            let v410 = v409 * 16u;
            let v411 = v410 & 31u;
            let v412 = v408 >> v411;
            let v413 = v412 & 65535u;
            p21 = v413;
            break;
          }
          let v414 = v395 >> 2u;
          let v415 = v414 * 4u;
          let v416 = v415 >> 2u;
          let v417 = SX[(v416 * 4u) >> 2u];
          let v418 = v395 & 3u;
          let v419 = v418 * 8u;
          let v420 = v419 & 31u;
          let v421 = v417 >> v420;
          let v422 = v421 & 255u;
          p21 = v422;
          break;
        }
        loop {
          if v255 {
            loop {
              let v423 = p21 & 32768u;
              let v424 = v423 << 16u;
              let v425 = p21 >> 10u;
              let v426 = v425 & 31u;
              let v427 = p21 & 1023u;
              let v428 = (v426 == 31u);
              if v428 {
                let v429 = v424 | 2139095040u;
                let v430 = v427 << 13u;
                let v431 = v429 | v430;
                let v432 = bitcast<f32>(v431);
                p22 = v432;
                break;
              }
              let v433 = (v426 == 0u);
              if v433 {
                let v434 = (v427 == 0u);
                if v434 {
                  let v435 = bitcast<f32>(v424);
                  p22 = v435;
                  break;
                }
                let v436 = f32(v427);
                let v437 = v436 * 5.9604645E-8f;
                let v438 = bitcast<u32>(v437);
                let v439 = v438 | v424;
                let v440 = bitcast<f32>(v439);
                p22 = v440;
                break;
              }
              let v441 = v426 + 112u;
              let v442 = v441 << 23u;
              let v443 = v424 | v442;
              let v444 = v427 << 13u;
              let v445 = v443 | v444;
              let v446 = bitcast<f32>(v445);
              p22 = v446;
              break;
            }
            p23 = p22;
            break;
          }
          let v447 = (v254 == 2u);
          if v447 {
            let v448 = p21 << 16u;
            let v449 = bitcast<f32>(v448);
            p23 = v449;
            break;
          }
          let v450 = bitcast<f32>(p21);
          p23 = v450;
          break;
        }
        let v451 = p23 - p10;
        let v452 = sp[1][2];
        let v453 = (v452 != 0u);
        if v453 {
          let v454 = v451 - v253;
          p24 = v454;
        } else {
          let v455 = exp(v451);
          let v456 = v455 / v252;
          p24 = v456;
        }
        p25 = p24;
      } else {
        p25 = bitcast<f32>(const_bits_7fc00000);
      }
      let v457 = p17 * v73;
      let v458 = v83 + v457;
      let v459 = v458 * 4u;
      let v460 = v459 >> 2u;
      let v461 = bitcast<u32>(p25);
      SO[(v460 * 4u) >> 2u] = v461;
      continuing {
        let v462 = p17 + 256u;
        p17 = v462;
      }
    }
    break;
  }
  return;
}
