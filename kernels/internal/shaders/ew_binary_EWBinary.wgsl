var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7f800000: u32 = 0x7f800000u;
@group(0) @binding(3) var<uniform> bp: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> BA: array<u32>;
@group(0) @binding(1) var<storage, read_write> BB: array<u32>;
@group(0) @binding(2) var<storage, read_write> BO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn EWBinary(@builtin(workgroup_id) a_EWBinary_gid: vec3<u32>, @builtin(local_invocation_id) a_EWBinary_tid: vec3<u32>) {
  var p1: bool;
  var p2: bool;
  var p3: u32;
  var p4: u32;
  var p5: f32;
  var p6: f32;
  var p7: u32;
  var p8: u32;
  var p9: bool;
  var p10: u32;
  var p11: u32;
  var p12: u32;
  var p13: i32;
  var p14: bool;
  var p15: bool;
  var p16: u32;
  var p17: u32;
  var p18: f32;
  var p19: f32;
  var p20: bool;
  var p21: bool;
  var p22: u32;
  var p23: u32;
  var p24: f32;
  var p25: f32;
  var p26: bool;
  var p27: bool;
  var p28: bool;
  var p29: bool;
  var p30: bool;
  var p31: bool;
  var p32: bool;
  var p33: bool;
  var p34: f32;
  var p35: f32;
  var p36: f32;
  var p37: f32;
  var p38: f32;
  var p39: f32;
  var p40: bool;
  var p41: bool;
  var p42: bool;
  var p43: f32;
  var p44: bool;
  var p45: u32;
  var p46: bool;
  var p47: bool;
  var p48: u32;
  var p49: bool;
  var p50: bool;
  var p51: u32;
  var p52: u32;
  var p53: u32;
  var p54: f32;
  var p55: f32;
  var p56: f32;
  var p57: f32;
  var p58: f32;
  var p59: f32;
  var p60: u32;
  var p61: f32;
  var p62: f32;
  var p63: f32;
  var p64: f32;
  var p65: bool;
  var p66: f32;
  var p67: f32;
  var p68: f32;
  var p69: u32;
  var p70: f32;
  var p71: f32;
  var p72: f32;
  var p73: f32;
  var p74: bool;
  var p75: f32;
  var p76: f32;
  var p77: f32;
  var p78: bool;
  var p79: f32;
  var p80: f32;
  var p81: f32;
  var p82: bool;
  var p83: u32;
  var p84: bool;
  var p85: bool;
  var p86: u32;
  var p87: bool;
  var p88: bool;
  var p89: u32;
  var p90: u32;
  var p91: u32;
  var p92: u32;
  var p93: u32;
  var p94: f32;
  var p95: f32;
  var p96: u32;
  var v99: bool;
  var v577: u32;
  let v96 = a_EWBinary_gid;
  let v97 = a_EWBinary_tid;
  loop {
    let v98 = bp[2][0];
    loop {
      v99 = (v98 == 1u);
      if v99 {
        p1 = v99;
      } else {
        let v100 = (v98 == 2u);
        p1 = v100;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v101 = (v98 == 6u);
      if v101 {
        p2 = v101;
      } else {
        let v102 = (v98 == 7u);
        p2 = v102;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v103 = (v98 == 5u);
      if v103 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v104 = 4u / p3;
    let v105 = bp[2][1];
    let v106 = v96[1];
    let v107 = v106 * v105;
    let v108 = v96[0];
    let v109 = v107 + v108;
    let v110 = v109 * 256u;
    let v111 = v97[0];
    let v112 = v110 + v111;
    let v113 = bp[0][3];
    let v114 = v113 / v104;
    let v115 = v112 + v114;
    let v116 = v115 * v104;
    let v117 = bp[0][0];
    let v118 = v113 + v117;
    let v119 = (v116 >= v118);
    if v119 {
      break;
    }
    let v120 = (v104 > 1u);
    if v120 {
      let v121 = v115 * 4u;
      let v122 = v121 >> 2u;
      let v123 = BO[(v122 * 4u) >> 2u];
      p4 = v123;
    } else {
      p4 = 0u;
    }
    p5 = f32();
    p6 = f32();
    p7 = p4;
    p8 = 0u;
    loop {
      let v124 = (p8 < v104);
      if !(v124) {
        break;
      }
      let v125 = v116 + p8;
      let v126 = i32(v125);
      let v127 = i32(v113);
      let v128 = v126 - v127;
      let v129 = (v128 < 0i);
      if v129 {
        p9 = v129;
      } else {
        let v130 = i32(v117);
        let v131 = (v128 >= v130);
        p9 = v131;
      }
      if p9 {
        p94 = p5;
        p95 = p6;
        p96 = p7;
        continue;
      }
      let v132 = u32(v128);
      let v133 = bp[0][1];
      let v134 = bp[0][2];
      p10 = v132;
      p11 = v133;
      p12 = v134;
      p13 = 5i;
      loop {
        let v135 = (p13 >= 0i);
        if !(v135) {
          break;
        }
        let v136 = bp[((u32(p13)) * 4u + 48u) >> 4u][(((u32(p13)) * 4u + 48u) >> 2u) & 3u];
        let v137 = p10 % v136;
        let v138 = p10 / v136;
        let v139 = bp[((u32(p13)) * 4u + 72u) >> 4u][(((u32(p13)) * 4u + 72u) >> 2u) & 3u];
        let v140 = v137 * v139;
        let v141 = p11 + v140;
        let v142 = bp[((u32(p13)) * 4u + 96u) >> 4u][(((u32(p13)) * 4u + 96u) >> 2u) & 3u];
        let v143 = v137 * v142;
        let v144 = p12 + v143;
        continuing {
          let v145 = p13 - 1i;
          p10 = v138;
          p11 = v141;
          p12 = v144;
          p13 = v145;
        }
      }
      let v146 = bp[1][0];
      loop {
        if v99 {
          p14 = v99;
        } else {
          let v147 = (v98 == 2u);
          p14 = v147;
        }
        if p14 {
          p16 = 2u;
          break;
        }
        let v148 = (v98 == 6u);
        if v148 {
          p15 = v148;
        } else {
          let v149 = (v98 == 7u);
          p15 = v149;
        }
        if p15 {
          p16 = 1u;
          break;
        }
        let v150 = (v98 == 5u);
        if v150 {
          p16 = 8u;
          break;
        }
        p16 = 4u;
        break;
      }
      loop {
        let v151 = (p16 == 4u);
        if v151 {
          let v152 = p11 * 4u;
          let v153 = v152 >> 2u;
          let v154 = BA[(v153 * 4u) >> 2u];
          p17 = v154;
          break;
        }
        let v155 = (p16 == 2u);
        if v155 {
          let v156 = p11 >> 1u;
          let v157 = v156 * 4u;
          let v158 = v157 >> 2u;
          let v159 = BA[(v158 * 4u) >> 2u];
          let v160 = p11 & 1u;
          let v161 = v160 * 16u;
          let v162 = v161 & 31u;
          let v163 = v159 >> v162;
          let v164 = v163 & 65535u;
          p17 = v164;
          break;
        }
        let v165 = p11 >> 2u;
        let v166 = v165 * 4u;
        let v167 = v166 >> 2u;
        let v168 = BA[(v167 * 4u) >> 2u];
        let v169 = p11 & 3u;
        let v170 = v169 * 8u;
        let v171 = v170 & 31u;
        let v172 = v168 >> v171;
        let v173 = v172 & 255u;
        p17 = v173;
        break;
      }
      loop {
        if v99 {
          loop {
            let v174 = p17 & 32768u;
            let v175 = v174 << 16u;
            let v176 = p17 >> 10u;
            let v177 = v176 & 31u;
            let v178 = p17 & 1023u;
            let v179 = (v177 == 31u);
            if v179 {
              let v180 = v175 | 2139095040u;
              let v181 = v178 << 13u;
              let v182 = v180 | v181;
              let v183 = bitcast<f32>(v182);
              p18 = v183;
              break;
            }
            let v184 = (v177 == 0u);
            if v184 {
              let v185 = (v178 == 0u);
              if v185 {
                let v186 = bitcast<f32>(v175);
                p18 = v186;
                break;
              }
              let v187 = f32(v178);
              let v188 = v187 * 5.9604645E-8f;
              let v189 = bitcast<u32>(v188);
              let v190 = v189 | v175;
              let v191 = bitcast<f32>(v190);
              p18 = v191;
              break;
            }
            let v192 = v177 + 112u;
            let v193 = v192 << 23u;
            let v194 = v175 | v193;
            let v195 = v178 << 13u;
            let v196 = v194 | v195;
            let v197 = bitcast<f32>(v196);
            p18 = v197;
            break;
          }
          p19 = p18;
          break;
        }
        let v198 = (v98 == 2u);
        if v198 {
          let v199 = p17 << 16u;
          let v200 = bitcast<f32>(v199);
          p19 = v200;
          break;
        }
        let v201 = bitcast<f32>(p17);
        p19 = v201;
        break;
      }
      loop {
        if v99 {
          p20 = v99;
        } else {
          let v202 = (v98 == 2u);
          p20 = v202;
        }
        if p20 {
          p22 = 2u;
          break;
        }
        let v203 = (v98 == 6u);
        if v203 {
          p21 = v203;
        } else {
          let v204 = (v98 == 7u);
          p21 = v204;
        }
        if p21 {
          p22 = 1u;
          break;
        }
        let v205 = (v98 == 5u);
        if v205 {
          p22 = 8u;
          break;
        }
        p22 = 4u;
        break;
      }
      loop {
        let v206 = (p22 == 4u);
        if v206 {
          let v207 = p12 * 4u;
          let v208 = v207 >> 2u;
          let v209 = BB[(v208 * 4u) >> 2u];
          p23 = v209;
          break;
        }
        let v210 = (p22 == 2u);
        if v210 {
          let v211 = p12 >> 1u;
          let v212 = v211 * 4u;
          let v213 = v212 >> 2u;
          let v214 = BB[(v213 * 4u) >> 2u];
          let v215 = p12 & 1u;
          let v216 = v215 * 16u;
          let v217 = v216 & 31u;
          let v218 = v214 >> v217;
          let v219 = v218 & 65535u;
          p23 = v219;
          break;
        }
        let v220 = p12 >> 2u;
        let v221 = v220 * 4u;
        let v222 = v221 >> 2u;
        let v223 = BB[(v222 * 4u) >> 2u];
        let v224 = p12 & 3u;
        let v225 = v224 * 8u;
        let v226 = v225 & 31u;
        let v227 = v223 >> v226;
        let v228 = v227 & 255u;
        p23 = v228;
        break;
      }
      loop {
        if v99 {
          loop {
            let v229 = p23 & 32768u;
            let v230 = v229 << 16u;
            let v231 = p23 >> 10u;
            let v232 = v231 & 31u;
            let v233 = p23 & 1023u;
            let v234 = (v232 == 31u);
            if v234 {
              let v235 = v230 | 2139095040u;
              let v236 = v233 << 13u;
              let v237 = v235 | v236;
              let v238 = bitcast<f32>(v237);
              p24 = v238;
              break;
            }
            let v239 = (v232 == 0u);
            if v239 {
              let v240 = (v233 == 0u);
              if v240 {
                let v241 = bitcast<f32>(v230);
                p24 = v241;
                break;
              }
              let v242 = f32(v233);
              let v243 = v242 * 5.9604645E-8f;
              let v244 = bitcast<u32>(v243);
              let v245 = v244 | v230;
              let v246 = bitcast<f32>(v245);
              p24 = v246;
              break;
            }
            let v247 = v232 + 112u;
            let v248 = v247 << 23u;
            let v249 = v230 | v248;
            let v250 = v233 << 13u;
            let v251 = v249 | v250;
            let v252 = bitcast<f32>(v251);
            p24 = v252;
            break;
          }
          p25 = p24;
          break;
        }
        let v253 = (v98 == 2u);
        if v253 {
          let v254 = p23 << 16u;
          let v255 = bitcast<f32>(v254);
          p25 = v255;
          break;
        }
        let v256 = bitcast<f32>(p23);
        p25 = v256;
        break;
      }
      loop {
        switch v146 {
          case 0u: {
            let v257 = p19 + p25;
            p39 = v257;
            p40 = true;
          }
          case 1u: {
            let v258 = p19 - p25;
            p39 = v258;
            p40 = true;
          }
          case 2u: {
            let v259 = p19 * p25;
            p39 = v259;
            p40 = true;
          }
          case 3u: {
            let v260 = p19 / p25;
            p39 = v260;
            p40 = true;
          }
          case 4u: {
            loop {
              let v261 = (p25 == 0.0f);
              if v261 {
                p28 = v261;
              } else {
                let v262 = (p19 == 1.0f);
                p28 = v262;
              }
              if p28 {
                p38 = 1.0f;
                break;
              }
              let v263 = bitcast<u32>(p19);
              let v264 = v263 & 2139095040u;
              let v265 = (v264 == 2139095040u);
              if v265 {
                let v266 = v263 & 8388607u;
                let v267 = (v266 != 0u);
                p29 = v267;
              } else {
                p29 = v265;
              }
              if p29 {
                p31 = p29;
              } else {
                let v268 = bitcast<u32>(p25);
                let v269 = v268 & 2139095040u;
                let v270 = (v269 == 2139095040u);
                if v270 {
                  let v271 = v268 & 8388607u;
                  let v272 = (v271 != 0u);
                  p30 = v272;
                } else {
                  p30 = v270;
                }
                p31 = p30;
              }
              if p31 {
                p38 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v273 = floor(p25);
              let v274 = (p25 == v273);
              if v274 {
                let v275 = abs(p25);
                let v276 = (v275 < 16777216.0f);
                p32 = v276;
              } else {
                p32 = v274;
              }
              if p32 {
                let v277 = abs(p25);
                let v278 = v277 % 2.0f;
                let v279 = (v278 == 1.0f);
                p33 = v279;
              } else {
                p33 = p32;
              }
              let v280 = (p19 < 0.0f);
              if v280 {
                let v281 = !p32;
                if v281 {
                  p38 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v282 = -p19;
                let v283 = pow(v282, p25);
                if p33 {
                  let v284 = -v283;
                  p37 = v284;
                } else {
                  p37 = v283;
                }
                p38 = p37;
                break;
              }
              let v285 = (p19 == 0.0f);
              if v285 {
                let v286 = (p25 > 0.0f);
                if v286 {
                  if p33 {
                    p36 = p19;
                  } else {
                    p36 = 0.0f;
                  }
                  p38 = p36;
                  break;
                }
                if p33 {
                  let v287 = (v263 != 0u);
                  if v287 {
                    p34 = bitcast<f32>(const_bits_ff800000);
                  } else {
                    p34 = bitcast<f32>(const_bits_7f800000);
                  }
                  p35 = p34;
                } else {
                  p35 = bitcast<f32>(const_bits_7f800000);
                }
                p38 = p35;
                break;
              }
              let v288 = pow(p19, p25);
              p38 = v288;
              break;
            }
            p39 = p38;
            p40 = true;
          }
          case 5u: {
            let v289 = bitcast<u32>(p19);
            let v290 = v289 & 2139095040u;
            let v291 = (v290 == 2139095040u);
            if v291 {
              let v292 = v289 & 8388607u;
              let v293 = (v292 != 0u);
              p26 = v293;
            } else {
              p26 = v291;
            }
            if p26 {
              p39 = p19;
              p40 = true;
              break;
            }
            let v294 = bitcast<u32>(p25);
            let v295 = v294 & 2139095040u;
            let v296 = (v295 == 2139095040u);
            if v296 {
              let v297 = v294 & 8388607u;
              let v298 = (v297 != 0u);
              p27 = v298;
            } else {
              p27 = v296;
            }
            if p27 {
              p39 = p25;
              p40 = true;
              break;
            }
            let v299 = min(p19, p25);
            p39 = v299;
            p40 = true;
          }
          default: {
            p39 = p6;
            p40 = false;
          }
        }
        if p40 {
          p43 = p39;
          break;
        }
        let v300 = bitcast<u32>(p19);
        let v301 = v300 & 2139095040u;
        let v302 = (v301 == 2139095040u);
        if v302 {
          let v303 = v300 & 8388607u;
          let v304 = (v303 != 0u);
          p41 = v304;
        } else {
          p41 = v302;
        }
        if p41 {
          p43 = p19;
          break;
        }
        let v305 = bitcast<u32>(p25);
        let v306 = v305 & 2139095040u;
        let v307 = (v306 == 2139095040u);
        if v307 {
          let v308 = v305 & 8388607u;
          let v309 = (v308 != 0u);
          p42 = v309;
        } else {
          p42 = v307;
        }
        if p42 {
          p43 = p25;
          break;
        }
        let v310 = max(p19, p25);
        p43 = v310;
        break;
      }
      let v311 = bp[1][1];
      let v312 = (v311 != 255u);
      if v312 {
        loop {
          if v99 {
            loop {
              let v313 = bitcast<u32>(p43);
              let v314 = v313 >> 16u;
              let v315 = v314 & 32768u;
              let v316 = v313 & 2147483647u;
              let v317 = (v316 > 2139095040u);
              if v317 {
                let v318 = v315 | 32256u;
                p52 = v318;
                break;
              }
              let v319 = (v316 >= 1199566848u);
              if v319 {
                let v320 = v315 | 31744u;
                p52 = v320;
                break;
              }
              let v321 = (v316 < 855638017u);
              if v321 {
                p52 = v315;
                break;
              }
              let v322 = v316 >> 23u;
              let v323 = (v322 < 113u);
              if v323 {
                let v324 = v316 & 8388607u;
                let v325 = v324 | 8388608u;
                let v326 = 126u - v322;
                let v327 = v326 & 31u;
                let v328 = v325 >> v327;
                let v329 = 1u << v327;
                let v330 = v329 - 1u;
                let v331 = v325 & v330;
                let v332 = v326 - 1u;
                let v333 = v332 & 31u;
                let v334 = 1u << v333;
                let v335 = (v331 > v334);
                if v335 {
                  p50 = v335;
                } else {
                  let v336 = (v331 == v334);
                  if v336 {
                    let v337 = v328 & 1u;
                    let v338 = (v337 != 0u);
                    p49 = v338;
                  } else {
                    p49 = v336;
                  }
                  p50 = p49;
                }
                if p50 {
                  let v339 = v328 + 1u;
                  p51 = v339;
                } else {
                  p51 = v328;
                }
                let v340 = v315 | p51;
                p52 = v340;
                break;
              }
              let v341 = v316 & 8388607u;
              let v342 = v322 - 112u;
              let v343 = v342 << 10u;
              let v344 = v341 >> 13u;
              let v345 = v343 | v344;
              let v346 = v341 & 8191u;
              let v347 = (v346 > 4096u);
              if v347 {
                p47 = v347;
              } else {
                let v348 = (v346 == 4096u);
                if v348 {
                  let v349 = v345 & 1u;
                  let v350 = (v349 != 0u);
                  p46 = v350;
                } else {
                  p46 = v348;
                }
                p47 = p46;
              }
              if p47 {
                let v351 = v345 + 1u;
                p48 = v351;
              } else {
                p48 = v345;
              }
              let v352 = v315 | p48;
              p52 = v352;
              break;
            }
            p53 = p52;
            break;
          }
          let v353 = (v98 == 2u);
          if v353 {
            loop {
              let v354 = bitcast<u32>(p43);
              let v355 = v354 & 2139095040u;
              let v356 = (v355 == 2139095040u);
              if v356 {
                let v357 = v354 & 8388607u;
                let v358 = (v357 != 0u);
                p44 = v358;
              } else {
                p44 = v356;
              }
              if p44 {
                let v359 = v354 >> 16u;
                let v360 = v359 | 64u;
                let v361 = v360 & 65535u;
                p45 = v361;
                break;
              }
              let v362 = v354 + 32767u;
              let v363 = v354 >> 16u;
              let v364 = v363 & 1u;
              let v365 = v362 + v364;
              let v366 = v365 >> 16u;
              p45 = v366;
              break;
            }
            p53 = p45;
            break;
          }
          let v367 = bitcast<u32>(p43);
          p53 = v367;
          break;
        }
        loop {
          if v99 {
            loop {
              let v368 = p53 & 32768u;
              let v369 = v368 << 16u;
              let v370 = p53 >> 10u;
              let v371 = v370 & 31u;
              let v372 = p53 & 1023u;
              let v373 = (v371 == 31u);
              if v373 {
                let v374 = v369 | 2139095040u;
                let v375 = v372 << 13u;
                let v376 = v374 | v375;
                let v377 = bitcast<f32>(v376);
                p54 = v377;
                break;
              }
              let v378 = (v371 == 0u);
              if v378 {
                let v379 = (v372 == 0u);
                if v379 {
                  let v380 = bitcast<f32>(v369);
                  p54 = v380;
                  break;
                }
                let v381 = f32(v372);
                let v382 = v381 * 5.9604645E-8f;
                let v383 = bitcast<u32>(v382);
                let v384 = v383 | v369;
                let v385 = bitcast<f32>(v384);
                p54 = v385;
                break;
              }
              let v386 = v371 + 112u;
              let v387 = v386 << 23u;
              let v388 = v369 | v387;
              let v389 = v372 << 13u;
              let v390 = v388 | v389;
              let v391 = bitcast<f32>(v390);
              p54 = v391;
              break;
            }
            p55 = p54;
            break;
          }
          let v392 = (v98 == 2u);
          if v392 {
            let v393 = p53 << 16u;
            let v394 = bitcast<f32>(v393);
            p55 = v394;
            break;
          }
          let v395 = bitcast<f32>(p53);
          p55 = v395;
          break;
        }
        let v396 = bitcast<f32>(bp[1][2]);
        let v397 = bitcast<f32>(bp[1][3]);
        loop {
          switch v311 {
            case 1u: {
              let v398 = bitcast<u32>(p55);
              let v399 = v398 ^ 2147483648u;
              let v400 = bitcast<f32>(v399);
              p77 = v400;
              p78 = true;
            }
            case 2u: {
              let v401 = bitcast<u32>(p55);
              let v402 = v401 & 2147483647u;
              let v403 = bitcast<f32>(v402);
              p77 = v403;
              p78 = true;
            }
            case 3u: {
              let v404 = sqrt(p55);
              p77 = v404;
              p78 = true;
            }
            case 4u: {
              let v405 = 1.0f / p55;
              p77 = v405;
              p78 = true;
            }
            case 5u: {
              let v406 = exp(p55);
              p77 = v406;
              p78 = true;
            }
            case 6u: {
              let v407 = log(p55);
              p77 = v407;
              p78 = true;
            }
            case 7u: {
              let v408 = abs(p55);
              let v409 = min(v408, 20.0f);
              let v410 = -2.0f * v409;
              let v411 = exp(v410);
              let v412 = 1.0f - v411;
              let v413 = 1.0f + v411;
              let v414 = v412 / v413;
              let v415 = (p55 < 0.0f);
              if v415 {
                let v416 = -v414;
                p76 = v416;
              } else {
                let v417 = bitcast<u32>(p55);
                let v418 = v417 & 2139095040u;
                let v419 = (v418 == 2139095040u);
                if v419 {
                  let v420 = v417 & 8388607u;
                  let v421 = (v420 != 0u);
                  p74 = v421;
                } else {
                  p74 = v419;
                }
                if p74 {
                  p75 = p55;
                } else {
                  p75 = v414;
                }
                p76 = p75;
              }
              p77 = p76;
              p78 = true;
            }
            case 8u: {
              loop {
                let v422 = abs(p55);
                let v423 = (v422 >= 3.9f);
                if v423 {
                  let v424 = (p55 < 0.0f);
                  if v424 {
                    p72 = -1.0f;
                  } else {
                    p72 = 1.0f;
                  }
                  p73 = p72;
                  break;
                }
                let v425 = v422 * v422;
                p67 = v422;
                p68 = v422;
                p69 = 0u;
                loop {
                  let v426 = (p69 < 80u);
                  if !(v426) {
                    p70 = p68;
                    break;
                  }
                  let v427 = 2.0f * v425;
                  let v428 = p67 * v427;
                  let v429 = 2u * p69;
                  let v430 = v429 + 3u;
                  let v431 = f32(v430);
                  let v432 = v428 / v431;
                  let v433 = p68 + v432;
                  let v434 = v433 * 1E-8f;
                  let v435 = (v432 < v434);
                  if v435 {
                    p70 = v433;
                    break;
                  }
                  continuing {
                    let v436 = p69 + 1u;
                    p67 = v432;
                    p68 = v433;
                    p69 = v436;
                  }
                }
                let v437 = -v425;
                let v438 = exp(v437);
                let v439 = 1.1283792f * v438;
                let v440 = v439 * p70;
                let v441 = (p55 < 0.0f);
                if v441 {
                  let v442 = -v440;
                  p71 = v442;
                } else {
                  p71 = v440;
                }
                p73 = p71;
                break;
              }
              p77 = p73;
              p78 = true;
            }
            case 9u: {
              let v443 = -p55;
              let v444 = exp(v443);
              let v445 = 1.0f + v444;
              let v446 = 1.0f / v445;
              p77 = v446;
              p78 = true;
            }
            case 10u: {
              let v447 = bitcast<u32>(p55);
              let v448 = v447 & 2139095040u;
              let v449 = (v448 == 2139095040u);
              if v449 {
                let v450 = v447 & 8388607u;
                let v451 = (v450 != 0u);
                p65 = v451;
              } else {
                p65 = v449;
              }
              if p65 {
                p66 = p55;
              } else {
                let v452 = max(p55, 0.0f);
                p66 = v452;
              }
              p77 = p66;
              p78 = true;
            }
            case 11u: {
              let v453 = p55 * 0.5f;
              let v454 = p55 * 0.70710677f;
              loop {
                let v455 = abs(v454);
                let v456 = (v455 >= 3.9f);
                if v456 {
                  let v457 = (v454 < 0.0f);
                  if v457 {
                    p63 = -1.0f;
                  } else {
                    p63 = 1.0f;
                  }
                  p64 = p63;
                  break;
                }
                let v458 = v455 * v455;
                p58 = v455;
                p59 = v455;
                p60 = 0u;
                loop {
                  let v459 = (p60 < 80u);
                  if !(v459) {
                    p61 = p59;
                    break;
                  }
                  let v460 = 2.0f * v458;
                  let v461 = p58 * v460;
                  let v462 = 2u * p60;
                  let v463 = v462 + 3u;
                  let v464 = f32(v463);
                  let v465 = v461 / v464;
                  let v466 = p59 + v465;
                  let v467 = v466 * 1E-8f;
                  let v468 = (v465 < v467);
                  if v468 {
                    p61 = v466;
                    break;
                  }
                  continuing {
                    let v469 = p60 + 1u;
                    p58 = v465;
                    p59 = v466;
                    p60 = v469;
                  }
                }
                let v470 = -v458;
                let v471 = exp(v470);
                let v472 = 1.1283792f * v471;
                let v473 = v472 * p61;
                let v474 = (v454 < 0.0f);
                if v474 {
                  let v475 = -v473;
                  p62 = v475;
                } else {
                  p62 = v473;
                }
                p64 = p62;
                break;
              }
              let v476 = 1.0f + p64;
              let v477 = v453 * v476;
              p77 = v477;
              p78 = true;
            }
            case 12u: {
              let v478 = 0.044715f * p55;
              let v479 = v478 * p55;
              let v480 = v479 * p55;
              let v481 = p55 + v480;
              let v482 = 0.7978846f * v481;
              let v483 = abs(v482);
              let v484 = min(v483, 20.0f);
              let v485 = -2.0f * v484;
              let v486 = exp(v485);
              let v487 = 1.0f - v486;
              let v488 = 1.0f + v486;
              let v489 = v487 / v488;
              let v490 = (v482 < 0.0f);
              if v490 {
                let v491 = -v489;
                p57 = v491;
              } else {
                p57 = v489;
              }
              let v492 = 0.5f * p55;
              let v493 = 1.0f + p57;
              let v494 = v492 * v493;
              p77 = v494;
              p78 = true;
            }
            case 13u: {
              let v495 = -p55;
              let v496 = exp(v495);
              let v497 = 1.0f + v496;
              let v498 = p55 / v497;
              p77 = v498;
              p78 = true;
            }
            case 14u: {
              let v499 = v396 * p55;
              let v500 = v499 + v397;
              let v501 = min(1.0f, v500);
              let v502 = max(0.0f, v501);
              p77 = v502;
              p78 = true;
            }
            case 15u: {
              let v503 = p55 / 6.0f;
              let v504 = v503 + 0.5f;
              let v505 = min(1.0f, v504);
              let v506 = max(0.0f, v505);
              let v507 = p55 * v506;
              p77 = v507;
              p78 = true;
            }
            case 16u: {
              let v508 = max(p55, v396);
              let v509 = min(v508, v397);
              p77 = v509;
              p78 = true;
            }
            case 17u: {
              let v510 = (p55 >= 0.0f);
              if v510 {
                p56 = p55;
              } else {
                let v511 = v396 * p55;
                p56 = v511;
              }
              p77 = p56;
              p78 = true;
            }
            default: {
              p77 = p5;
              p78 = false;
            }
          }
          if p78 {
            p79 = p77;
            break;
          }
          p79 = p55;
          break;
        }
        p80 = p79;
        p81 = p79;
      } else {
        p80 = p5;
        p81 = p43;
      }
      loop {
        if v99 {
          loop {
            let v512 = bitcast<u32>(p81);
            let v513 = v512 >> 16u;
            let v514 = v513 & 32768u;
            let v515 = v512 & 2147483647u;
            let v516 = (v515 > 2139095040u);
            if v516 {
              let v517 = v514 | 32256u;
              p90 = v517;
              break;
            }
            let v518 = (v515 >= 1199566848u);
            if v518 {
              let v519 = v514 | 31744u;
              p90 = v519;
              break;
            }
            let v520 = (v515 < 855638017u);
            if v520 {
              p90 = v514;
              break;
            }
            let v521 = v515 >> 23u;
            let v522 = (v521 < 113u);
            if v522 {
              let v523 = v515 & 8388607u;
              let v524 = v523 | 8388608u;
              let v525 = 126u - v521;
              let v526 = v525 & 31u;
              let v527 = v524 >> v526;
              let v528 = 1u << v526;
              let v529 = v528 - 1u;
              let v530 = v524 & v529;
              let v531 = v525 - 1u;
              let v532 = v531 & 31u;
              let v533 = 1u << v532;
              let v534 = (v530 > v533);
              if v534 {
                p88 = v534;
              } else {
                let v535 = (v530 == v533);
                if v535 {
                  let v536 = v527 & 1u;
                  let v537 = (v536 != 0u);
                  p87 = v537;
                } else {
                  p87 = v535;
                }
                p88 = p87;
              }
              if p88 {
                let v538 = v527 + 1u;
                p89 = v538;
              } else {
                p89 = v527;
              }
              let v539 = v514 | p89;
              p90 = v539;
              break;
            }
            let v540 = v515 & 8388607u;
            let v541 = v521 - 112u;
            let v542 = v541 << 10u;
            let v543 = v540 >> 13u;
            let v544 = v542 | v543;
            let v545 = v540 & 8191u;
            let v546 = (v545 > 4096u);
            if v546 {
              p85 = v546;
            } else {
              let v547 = (v545 == 4096u);
              if v547 {
                let v548 = v544 & 1u;
                let v549 = (v548 != 0u);
                p84 = v549;
              } else {
                p84 = v547;
              }
              p85 = p84;
            }
            if p85 {
              let v550 = v544 + 1u;
              p86 = v550;
            } else {
              p86 = v544;
            }
            let v551 = v514 | p86;
            p90 = v551;
            break;
          }
          p91 = p90;
          break;
        }
        let v552 = (v98 == 2u);
        if v552 {
          loop {
            let v553 = bitcast<u32>(p81);
            let v554 = v553 & 2139095040u;
            let v555 = (v554 == 2139095040u);
            if v555 {
              let v556 = v553 & 8388607u;
              let v557 = (v556 != 0u);
              p82 = v557;
            } else {
              p82 = v555;
            }
            if p82 {
              let v558 = v553 >> 16u;
              let v559 = v558 | 64u;
              let v560 = v559 & 65535u;
              p83 = v560;
              break;
            }
            let v561 = v553 + 32767u;
            let v562 = v553 >> 16u;
            let v563 = v562 & 1u;
            let v564 = v561 + v563;
            let v565 = v564 >> 16u;
            p83 = v565;
            break;
          }
          p91 = p83;
          break;
        }
        let v566 = bitcast<u32>(p81);
        p91 = v566;
        break;
      }
      if v120 {
        let v567 = p3 * 8u;
        let v568 = p8 * v567;
        let v569 = (p3 == 2u);
        if v569 {
          p92 = 65535u;
        } else {
          p92 = 255u;
        }
        let v570 = v568 & 31u;
        let v571 = p92 << v570;
        let v572 = ~v571;
        let v573 = p7 & v572;
        let v574 = p91 << v570;
        let v575 = v574 & v571;
        let v576 = v573 | v575;
        p93 = v576;
      } else {
        p93 = p91;
      }
      p94 = p80;
      p95 = p43;
      p96 = p93;
      continuing {
        v577 = p8 + 1u;
        p5 = p94;
        p6 = p95;
        p7 = p96;
        p8 = v577;
      }
    }
    let v578 = v115 * 4u;
    let v579 = v578 >> 2u;
    BO[(v579 * 4u) >> 2u] = p7;
    break;
  }
  return;
}
