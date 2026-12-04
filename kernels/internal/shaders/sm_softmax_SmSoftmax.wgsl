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
  var v86: bool;
  var v183: bool;
  var v253: bool;
  let v62 = a_SmSoftmax_gid;
  let v63 = a_SmSoftmax_tid;
  loop {
    let v64 = v62[1];
    let v65 = sp[1][3];
    let v66 = v64 * v65;
    let v67 = v62[0];
    let v68 = v66 + v67;
    let v69 = v63[0];
    let v70 = sp[0][1];
    let v71 = sp[1][1];
    let v72 = v68 / v71;
    let v73 = sp[1][0];
    let v74 = v72 * v73;
    let v75 = v74 * v71;
    let v76 = v70 + v75;
    let v77 = v68 % v71;
    let v78 = v76 + v77;
    let v79 = sp[0][2];
    let v80 = v79 + v75;
    let v81 = v80 + v77;
    p1 = bitcast<f32>(const_bits_ff800000);
    p2 = v69;
    loop {
      let v82 = (p2 < v73);
      if !(v82) {
        break;
      }
      let v83 = sp[0][0];
      let v84 = p2 * v71;
      let v85 = v78 + v84;
      loop {
        v86 = (v83 == 1u);
        if v86 {
          p53 = v86;
        } else {
          let v87 = (v83 == 2u);
          p53 = v87;
        }
        if p53 {
          p55 = 2u;
          break;
        }
        let v88 = (v83 == 6u);
        if v88 {
          p54 = v88;
        } else {
          let v89 = (v83 == 7u);
          p54 = v89;
        }
        if p54 {
          p55 = 1u;
          break;
        }
        let v90 = (v83 == 5u);
        if v90 {
          p55 = 8u;
          break;
        }
        p55 = 4u;
        break;
      }
      loop {
        let v91 = (p55 == 4u);
        if v91 {
          let v92 = v85 * 4u;
          let v93 = v92 >> 2u;
          let v94 = SX[(v93 * 4u) >> 2u];
          p56 = v94;
          break;
        }
        let v95 = (p55 == 2u);
        if v95 {
          let v96 = v85 >> 1u;
          let v97 = v96 * 4u;
          let v98 = v97 >> 2u;
          let v99 = SX[(v98 * 4u) >> 2u];
          let v100 = v85 & 1u;
          let v101 = v100 * 16u;
          let v102 = v101 & 31u;
          let v103 = v99 >> v102;
          let v104 = v103 & 65535u;
          p56 = v104;
          break;
        }
        let v105 = v85 >> 2u;
        let v106 = v105 * 4u;
        let v107 = v106 >> 2u;
        let v108 = SX[(v107 * 4u) >> 2u];
        let v109 = v85 & 3u;
        let v110 = v109 * 8u;
        let v111 = v110 & 31u;
        let v112 = v108 >> v111;
        let v113 = v112 & 255u;
        p56 = v113;
        break;
      }
      loop {
        if v86 {
          loop {
            let v114 = p56 & 32768u;
            let v115 = v114 << 16u;
            let v116 = p56 >> 10u;
            let v117 = v116 & 31u;
            let v118 = p56 & 1023u;
            let v119 = (v117 == 31u);
            if v119 {
              let v120 = v115 | 2139095040u;
              let v121 = v118 << 13u;
              let v122 = v120 | v121;
              let v123 = bitcast<f32>(v122);
              p57 = v123;
              break;
            }
            let v124 = (v117 == 0u);
            if v124 {
              let v125 = (v118 == 0u);
              if v125 {
                let v126 = bitcast<f32>(v115);
                p57 = v126;
                break;
              }
              let v127 = f32(v118);
              let v128 = v127 * 5.9604645E-8f;
              let v129 = bitcast<u32>(v128);
              let v130 = v129 | v115;
              let v131 = bitcast<f32>(v130);
              p57 = v131;
              break;
            }
            let v132 = v117 + 112u;
            let v133 = v132 << 23u;
            let v134 = v115 | v133;
            let v135 = v118 << 13u;
            let v136 = v134 | v135;
            let v137 = bitcast<f32>(v136);
            p57 = v137;
            break;
          }
          p58 = p57;
          break;
        }
        let v138 = (v83 == 2u);
        if v138 {
          let v139 = p56 << 16u;
          let v140 = bitcast<f32>(v139);
          p58 = v140;
          break;
        }
        let v141 = bitcast<f32>(p56);
        p58 = v141;
        break;
      }
      let v142 = bitcast<u32>(p1);
      let v143 = v142 & 2139095040u;
      let v144 = (v143 == 2139095040u);
      if v144 {
        let v145 = v142 & 8388607u;
        let v146 = (v145 != 0u);
        p59 = v146;
      } else {
        p59 = v144;
      }
      if p59 {
        p62 = p1;
      } else {
        let v147 = bitcast<u32>(p58);
        let v148 = v147 & 2139095040u;
        let v149 = (v148 == 2139095040u);
        if v149 {
          let v150 = v147 & 8388607u;
          let v151 = (v150 != 0u);
          p60 = v151;
        } else {
          p60 = v149;
        }
        if p60 {
          p61 = p58;
        } else {
          let v152 = max(p1, p58);
          p61 = v152;
        }
        p62 = p61;
      }
      continuing {
        let v153 = p2 + 256u;
        p1 = p62;
        p2 = v153;
      }
    }
    ssh[v69] = p1;
    workgroupBarrier();
    p3 = 128u;
    loop {
      let v154 = (p3 > 0u);
      if !(v154) {
        break;
      }
      let v155 = (v69 < p3);
      if v155 {
        let v156 = ssh[v69];
        let v157 = v69 + p3;
        let v158 = ssh[v157];
        let v159 = bitcast<u32>(v156);
        let v160 = v159 & 2139095040u;
        let v161 = (v160 == 2139095040u);
        if v161 {
          let v162 = v159 & 8388607u;
          let v163 = (v162 != 0u);
          p4 = v163;
        } else {
          p4 = v161;
        }
        if p4 {
          p7 = v156;
        } else {
          let v164 = bitcast<u32>(v158);
          let v165 = v164 & 2139095040u;
          let v166 = (v165 == 2139095040u);
          if v166 {
            let v167 = v164 & 8388607u;
            let v168 = (v167 != 0u);
            p5 = v168;
          } else {
            p5 = v166;
          }
          if p5 {
            p6 = v158;
          } else {
            let v169 = max(v156, v158);
            p6 = v169;
          }
          p7 = p6;
        }
        ssh[v69] = p7;
      }
      workgroupBarrier();
      continuing {
        let v170 = p3 >> 1u;
        p3 = v170;
      }
    }
    let v171 = ssh[0];
    workgroupBarrier();
    let v172 = bitcast<u32>(v171);
    let v173 = v172 & 2139095040u;
    let v174 = (v173 == 2139095040u);
    if v174 {
      let v175 = v172 & 8388607u;
      let v176 = (v175 != 0u);
      p8 = v176;
    } else {
      p8 = v174;
    }
    if p8 {
      p9 = p8;
    } else {
      let v177 = v172 & 2147483647u;
      let v178 = (v177 == 2139095040u);
      p9 = v178;
    }
    if p9 {
      p10 = 0.0f;
    } else {
      p10 = v171;
    }
    p11 = 0.0f;
    p12 = v69;
    loop {
      let v179 = (p12 < v73);
      if !(v179) {
        break;
      }
      let v180 = sp[0][0];
      let v181 = p12 * v71;
      let v182 = v78 + v181;
      loop {
        v183 = (v180 == 1u);
        if v183 {
          p47 = v183;
        } else {
          let v184 = (v180 == 2u);
          p47 = v184;
        }
        if p47 {
          p49 = 2u;
          break;
        }
        let v185 = (v180 == 6u);
        if v185 {
          p48 = v185;
        } else {
          let v186 = (v180 == 7u);
          p48 = v186;
        }
        if p48 {
          p49 = 1u;
          break;
        }
        let v187 = (v180 == 5u);
        if v187 {
          p49 = 8u;
          break;
        }
        p49 = 4u;
        break;
      }
      loop {
        let v188 = (p49 == 4u);
        if v188 {
          let v189 = v182 * 4u;
          let v190 = v189 >> 2u;
          let v191 = SX[(v190 * 4u) >> 2u];
          p50 = v191;
          break;
        }
        let v192 = (p49 == 2u);
        if v192 {
          let v193 = v182 >> 1u;
          let v194 = v193 * 4u;
          let v195 = v194 >> 2u;
          let v196 = SX[(v195 * 4u) >> 2u];
          let v197 = v182 & 1u;
          let v198 = v197 * 16u;
          let v199 = v198 & 31u;
          let v200 = v196 >> v199;
          let v201 = v200 & 65535u;
          p50 = v201;
          break;
        }
        let v202 = v182 >> 2u;
        let v203 = v202 * 4u;
        let v204 = v203 >> 2u;
        let v205 = SX[(v204 * 4u) >> 2u];
        let v206 = v182 & 3u;
        let v207 = v206 * 8u;
        let v208 = v207 & 31u;
        let v209 = v205 >> v208;
        let v210 = v209 & 255u;
        p50 = v210;
        break;
      }
      loop {
        if v183 {
          loop {
            let v211 = p50 & 32768u;
            let v212 = v211 << 16u;
            let v213 = p50 >> 10u;
            let v214 = v213 & 31u;
            let v215 = p50 & 1023u;
            let v216 = (v214 == 31u);
            if v216 {
              let v217 = v212 | 2139095040u;
              let v218 = v215 << 13u;
              let v219 = v217 | v218;
              let v220 = bitcast<f32>(v219);
              p51 = v220;
              break;
            }
            let v221 = (v214 == 0u);
            if v221 {
              let v222 = (v215 == 0u);
              if v222 {
                let v223 = bitcast<f32>(v212);
                p51 = v223;
                break;
              }
              let v224 = f32(v215);
              let v225 = v224 * 5.9604645E-8f;
              let v226 = bitcast<u32>(v225);
              let v227 = v226 | v212;
              let v228 = bitcast<f32>(v227);
              p51 = v228;
              break;
            }
            let v229 = v214 + 112u;
            let v230 = v229 << 23u;
            let v231 = v212 | v230;
            let v232 = v215 << 13u;
            let v233 = v231 | v232;
            let v234 = bitcast<f32>(v233);
            p51 = v234;
            break;
          }
          p52 = p51;
          break;
        }
        let v235 = (v180 == 2u);
        if v235 {
          let v236 = p50 << 16u;
          let v237 = bitcast<f32>(v236);
          p52 = v237;
          break;
        }
        let v238 = bitcast<f32>(p50);
        p52 = v238;
        break;
      }
      let v239 = p52 - p10;
      let v240 = exp(v239);
      let v241 = p11 + v240;
      continuing {
        let v242 = p12 + 256u;
        p11 = v241;
        p12 = v242;
      }
    }
    ssh[v69] = p11;
    workgroupBarrier();
    p13 = 128u;
    loop {
      let v243 = (p13 > 0u);
      if !(v243) {
        break;
      }
      let v244 = (v69 < p13);
      if v244 {
        let v245 = ssh[v69];
        let v246 = v69 + p13;
        let v247 = ssh[v246];
        let v248 = v245 + v247;
        ssh[v69] = v248;
      }
      workgroupBarrier();
      continuing {
        let v249 = p13 >> 1u;
        p13 = v249;
      }
    }
    let v250 = ssh[0];
    workgroupBarrier();
    let v251 = log(v250);
    let v252 = sp[0][0];
    loop {
      v253 = (v252 == 1u);
      if v253 {
        p14 = v253;
      } else {
        let v254 = (v252 == 2u);
        p14 = v254;
      }
      if p14 {
        p16 = 2u;
        break;
      }
      let v255 = (v252 == 6u);
      if v255 {
        p15 = v255;
      } else {
        let v256 = (v252 == 7u);
        p15 = v256;
      }
      if p15 {
        p16 = 1u;
        break;
      }
      let v257 = (v252 == 5u);
      if v257 {
        p16 = 8u;
        break;
      }
      p16 = 4u;
      break;
    }
    let v258 = (p16 == 2u);
    if v258 {
      let v259 = 2u * v69;
      p26 = v259;
      loop {
        let v260 = (p26 < v73);
        if !(v260) {
          break;
        }
        p27 = 0u;
        p28 = 0u;
        loop {
          let v261 = (p28 < 2u);
          if !(v261) {
            break;
          }
          let v262 = !p9;
          if v262 {
            let v263 = v78 + p26;
            let v264 = v263 + p28;
            loop {
              if v253 {
                p29 = v253;
              } else {
                let v265 = (v252 == 2u);
                p29 = v265;
              }
              if p29 {
                p31 = 2u;
                break;
              }
              let v266 = (v252 == 6u);
              if v266 {
                p30 = v266;
              } else {
                let v267 = (v252 == 7u);
                p30 = v267;
              }
              if p30 {
                p31 = 1u;
                break;
              }
              let v268 = (v252 == 5u);
              if v268 {
                p31 = 8u;
                break;
              }
              p31 = 4u;
              break;
            }
            loop {
              let v269 = (p31 == 4u);
              if v269 {
                let v270 = v264 * 4u;
                let v271 = v270 >> 2u;
                let v272 = SX[(v271 * 4u) >> 2u];
                p32 = v272;
                break;
              }
              let v273 = (p31 == 2u);
              if v273 {
                let v274 = v264 >> 1u;
                let v275 = v274 * 4u;
                let v276 = v275 >> 2u;
                let v277 = SX[(v276 * 4u) >> 2u];
                let v278 = v264 & 1u;
                let v279 = v278 * 16u;
                let v280 = v279 & 31u;
                let v281 = v277 >> v280;
                let v282 = v281 & 65535u;
                p32 = v282;
                break;
              }
              let v283 = v264 >> 2u;
              let v284 = v283 * 4u;
              let v285 = v284 >> 2u;
              let v286 = SX[(v285 * 4u) >> 2u];
              let v287 = v264 & 3u;
              let v288 = v287 * 8u;
              let v289 = v288 & 31u;
              let v290 = v286 >> v289;
              let v291 = v290 & 255u;
              p32 = v291;
              break;
            }
            loop {
              if v253 {
                loop {
                  let v292 = p32 & 32768u;
                  let v293 = v292 << 16u;
                  let v294 = p32 >> 10u;
                  let v295 = v294 & 31u;
                  let v296 = p32 & 1023u;
                  let v297 = (v295 == 31u);
                  if v297 {
                    let v298 = v293 | 2139095040u;
                    let v299 = v296 << 13u;
                    let v300 = v298 | v299;
                    let v301 = bitcast<f32>(v300);
                    p33 = v301;
                    break;
                  }
                  let v302 = (v295 == 0u);
                  if v302 {
                    let v303 = (v296 == 0u);
                    if v303 {
                      let v304 = bitcast<f32>(v293);
                      p33 = v304;
                      break;
                    }
                    let v305 = f32(v296);
                    let v306 = v305 * 5.9604645E-8f;
                    let v307 = bitcast<u32>(v306);
                    let v308 = v307 | v293;
                    let v309 = bitcast<f32>(v308);
                    p33 = v309;
                    break;
                  }
                  let v310 = v295 + 112u;
                  let v311 = v310 << 23u;
                  let v312 = v293 | v311;
                  let v313 = v296 << 13u;
                  let v314 = v312 | v313;
                  let v315 = bitcast<f32>(v314);
                  p33 = v315;
                  break;
                }
                p34 = p33;
                break;
              }
              let v316 = (v252 == 2u);
              if v316 {
                let v317 = p32 << 16u;
                let v318 = bitcast<f32>(v317);
                p34 = v318;
                break;
              }
              let v319 = bitcast<f32>(p32);
              p34 = v319;
              break;
            }
            let v320 = p34 - p10;
            let v321 = sp[1][2];
            let v322 = (v321 != 0u);
            if v322 {
              let v323 = v320 - v251;
              p35 = v323;
            } else {
              let v324 = exp(v320);
              let v325 = v324 / v250;
              p35 = v325;
            }
            p36 = p35;
          } else {
            p36 = bitcast<f32>(const_bits_7fc00000);
          }
          loop {
            if v253 {
              loop {
                let v326 = bitcast<u32>(p36);
                let v327 = v326 >> 16u;
                let v328 = v327 & 32768u;
                let v329 = v326 & 2147483647u;
                let v330 = (v329 > 2139095040u);
                if v330 {
                  let v331 = v328 | 32256u;
                  p45 = v331;
                  break;
                }
                let v332 = (v329 >= 1199566848u);
                if v332 {
                  let v333 = v328 | 31744u;
                  p45 = v333;
                  break;
                }
                let v334 = (v329 < 855638017u);
                if v334 {
                  p45 = v328;
                  break;
                }
                let v335 = v329 >> 23u;
                let v336 = (v335 < 113u);
                if v336 {
                  let v337 = v329 & 8388607u;
                  let v338 = v337 | 8388608u;
                  let v339 = 126u - v335;
                  let v340 = v339 & 31u;
                  let v341 = v338 >> v340;
                  let v342 = 1u << v340;
                  let v343 = v342 - 1u;
                  let v344 = v338 & v343;
                  let v345 = v339 - 1u;
                  let v346 = v345 & 31u;
                  let v347 = 1u << v346;
                  let v348 = (v344 > v347);
                  if v348 {
                    p43 = v348;
                  } else {
                    let v349 = (v344 == v347);
                    if v349 {
                      let v350 = v341 & 1u;
                      let v351 = (v350 != 0u);
                      p42 = v351;
                    } else {
                      p42 = v349;
                    }
                    p43 = p42;
                  }
                  if p43 {
                    let v352 = v341 + 1u;
                    p44 = v352;
                  } else {
                    p44 = v341;
                  }
                  let v353 = v328 | p44;
                  p45 = v353;
                  break;
                }
                let v354 = v329 & 8388607u;
                let v355 = v335 - 112u;
                let v356 = v355 << 10u;
                let v357 = v354 >> 13u;
                let v358 = v356 | v357;
                let v359 = v354 & 8191u;
                let v360 = (v359 > 4096u);
                if v360 {
                  p40 = v360;
                } else {
                  let v361 = (v359 == 4096u);
                  if v361 {
                    let v362 = v358 & 1u;
                    let v363 = (v362 != 0u);
                    p39 = v363;
                  } else {
                    p39 = v361;
                  }
                  p40 = p39;
                }
                if p40 {
                  let v364 = v358 + 1u;
                  p41 = v364;
                } else {
                  p41 = v358;
                }
                let v365 = v328 | p41;
                p45 = v365;
                break;
              }
              p46 = p45;
              break;
            }
            let v366 = (v252 == 2u);
            if v366 {
              loop {
                let v367 = bitcast<u32>(p36);
                let v368 = v367 & 2139095040u;
                let v369 = (v368 == 2139095040u);
                if v369 {
                  let v370 = v367 & 8388607u;
                  let v371 = (v370 != 0u);
                  p37 = v371;
                } else {
                  p37 = v369;
                }
                if p37 {
                  let v372 = v367 >> 16u;
                  let v373 = v372 | 64u;
                  let v374 = v373 & 65535u;
                  p38 = v374;
                  break;
                }
                let v375 = v367 + 32767u;
                let v376 = v367 >> 16u;
                let v377 = v376 & 1u;
                let v378 = v375 + v377;
                let v379 = v378 >> 16u;
                p38 = v379;
                break;
              }
              p46 = p38;
              break;
            }
            let v380 = bitcast<u32>(p36);
            p46 = v380;
            break;
          }
          let v381 = 16u * p28;
          let v382 = v381 & 31u;
          let v383 = p46 << v382;
          let v384 = p27 | v383;
          continuing {
            let v385 = p28 + 1u;
            p27 = v384;
            p28 = v385;
          }
        }
        let v386 = v81 + p26;
        let v387 = v386 * 2u;
        let v388 = v387 >> 2u;
        SO[(v388 * 4u) >> 2u] = p27;
        continuing {
          let v389 = p26 + 512u;
          p26 = v389;
        }
      }
      break;
    }
    p17 = v69;
    loop {
      let v390 = (p17 < v73);
      if !(v390) {
        break;
      }
      let v391 = !p9;
      if v391 {
        let v392 = p17 * v71;
        let v393 = v78 + v392;
        loop {
          if v253 {
            p18 = v253;
          } else {
            let v394 = (v252 == 2u);
            p18 = v394;
          }
          if p18 {
            p20 = 2u;
            break;
          }
          let v395 = (v252 == 6u);
          if v395 {
            p19 = v395;
          } else {
            let v396 = (v252 == 7u);
            p19 = v396;
          }
          if p19 {
            p20 = 1u;
            break;
          }
          let v397 = (v252 == 5u);
          if v397 {
            p20 = 8u;
            break;
          }
          p20 = 4u;
          break;
        }
        loop {
          let v398 = (p20 == 4u);
          if v398 {
            let v399 = v393 * 4u;
            let v400 = v399 >> 2u;
            let v401 = SX[(v400 * 4u) >> 2u];
            p21 = v401;
            break;
          }
          let v402 = (p20 == 2u);
          if v402 {
            let v403 = v393 >> 1u;
            let v404 = v403 * 4u;
            let v405 = v404 >> 2u;
            let v406 = SX[(v405 * 4u) >> 2u];
            let v407 = v393 & 1u;
            let v408 = v407 * 16u;
            let v409 = v408 & 31u;
            let v410 = v406 >> v409;
            let v411 = v410 & 65535u;
            p21 = v411;
            break;
          }
          let v412 = v393 >> 2u;
          let v413 = v412 * 4u;
          let v414 = v413 >> 2u;
          let v415 = SX[(v414 * 4u) >> 2u];
          let v416 = v393 & 3u;
          let v417 = v416 * 8u;
          let v418 = v417 & 31u;
          let v419 = v415 >> v418;
          let v420 = v419 & 255u;
          p21 = v420;
          break;
        }
        loop {
          if v253 {
            loop {
              let v421 = p21 & 32768u;
              let v422 = v421 << 16u;
              let v423 = p21 >> 10u;
              let v424 = v423 & 31u;
              let v425 = p21 & 1023u;
              let v426 = (v424 == 31u);
              if v426 {
                let v427 = v422 | 2139095040u;
                let v428 = v425 << 13u;
                let v429 = v427 | v428;
                let v430 = bitcast<f32>(v429);
                p22 = v430;
                break;
              }
              let v431 = (v424 == 0u);
              if v431 {
                let v432 = (v425 == 0u);
                if v432 {
                  let v433 = bitcast<f32>(v422);
                  p22 = v433;
                  break;
                }
                let v434 = f32(v425);
                let v435 = v434 * 5.9604645E-8f;
                let v436 = bitcast<u32>(v435);
                let v437 = v436 | v422;
                let v438 = bitcast<f32>(v437);
                p22 = v438;
                break;
              }
              let v439 = v424 + 112u;
              let v440 = v439 << 23u;
              let v441 = v422 | v440;
              let v442 = v425 << 13u;
              let v443 = v441 | v442;
              let v444 = bitcast<f32>(v443);
              p22 = v444;
              break;
            }
            p23 = p22;
            break;
          }
          let v445 = (v252 == 2u);
          if v445 {
            let v446 = p21 << 16u;
            let v447 = bitcast<f32>(v446);
            p23 = v447;
            break;
          }
          let v448 = bitcast<f32>(p21);
          p23 = v448;
          break;
        }
        let v449 = p23 - p10;
        let v450 = sp[1][2];
        let v451 = (v450 != 0u);
        if v451 {
          let v452 = v449 - v251;
          p24 = v452;
        } else {
          let v453 = exp(v449);
          let v454 = v453 / v250;
          p24 = v454;
        }
        p25 = p24;
      } else {
        p25 = bitcast<f32>(const_bits_7fc00000);
      }
      let v455 = p17 * v71;
      let v456 = v81 + v455;
      let v457 = v456 * 4u;
      let v458 = v457 >> 2u;
      let v459 = bitcast<u32>(p25);
      SO[(v458 * 4u) >> 2u] = v459;
      continuing {
        let v460 = p17 + 256u;
        p17 = v460;
      }
    }
    break;
  }
  return;
}
