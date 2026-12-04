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
  var p57: bool;
  var p58: f32;
  var p59: f32;
  var p60: f32;
  var p61: f32;
  var p62: u32;
  var p63: f32;
  var p64: f32;
  var p65: f32;
  var p66: f32;
  var p67: bool;
  var p68: f32;
  var p69: f32;
  var p70: f32;
  var p71: u32;
  var p72: f32;
  var p73: f32;
  var p74: f32;
  var p75: f32;
  var p76: bool;
  var p77: f32;
  var p78: f32;
  var p79: f32;
  var p80: bool;
  var p81: f32;
  var p82: f32;
  var p83: f32;
  var p84: bool;
  var p85: u32;
  var p86: bool;
  var p87: bool;
  var p88: u32;
  var p89: bool;
  var p90: bool;
  var p91: u32;
  var p92: u32;
  var p93: u32;
  var p94: u32;
  var p95: u32;
  var p96: f32;
  var p97: f32;
  var p98: u32;
  var v101: bool;
  var v584: u32;
  let v98 = a_EWBinary_gid;
  let v99 = a_EWBinary_tid;
  loop {
    let v100 = bp[2][0];
    loop {
      v101 = (v100 == 1u);
      if v101 {
        p1 = v101;
      } else {
        let v102 = (v100 == 2u);
        p1 = v102;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v103 = (v100 == 6u);
      if v103 {
        p2 = v103;
      } else {
        let v104 = (v100 == 7u);
        p2 = v104;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v105 = (v100 == 5u);
      if v105 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v106 = 4u / p3;
    let v107 = bp[2][1];
    let v108 = v98[1];
    let v109 = v108 * v107;
    let v110 = v98[0];
    let v111 = v109 + v110;
    let v112 = v111 * 256u;
    let v113 = v99[0];
    let v114 = v112 + v113;
    let v115 = bp[0][3];
    let v116 = v115 / v106;
    let v117 = v114 + v116;
    let v118 = v117 * v106;
    let v119 = bp[0][0];
    let v120 = v115 + v119;
    let v121 = (v118 >= v120);
    if v121 {
      break;
    }
    let v122 = (v106 > 1u);
    if v122 {
      let v123 = v117 * 4u;
      let v124 = v123 >> 2u;
      let v125 = BO[(v124 * 4u) >> 2u];
      p4 = v125;
    } else {
      p4 = 0u;
    }
    p5 = f32();
    p6 = f32();
    p7 = p4;
    p8 = 0u;
    loop {
      let v126 = (p8 < v106);
      if !(v126) {
        break;
      }
      let v127 = v118 + p8;
      let v128 = i32(v127);
      let v129 = i32(v115);
      let v130 = v128 - v129;
      let v131 = (v130 < 0i);
      if v131 {
        p9 = v131;
      } else {
        let v132 = i32(v119);
        let v133 = (v130 >= v132);
        p9 = v133;
      }
      if p9 {
        p96 = p5;
        p97 = p6;
        p98 = p7;
        continue;
      }
      let v134 = u32(v130);
      let v135 = bp[0][1];
      let v136 = bp[0][2];
      p10 = v134;
      p11 = v135;
      p12 = v136;
      p13 = 5i;
      loop {
        let v137 = (p13 >= 0i);
        if !(v137) {
          break;
        }
        let v138 = bp[((u32(p13)) * 4u + 48u) >> 4u][(((u32(p13)) * 4u + 48u) >> 2u) & 3u];
        let v139 = p10 % v138;
        let v140 = p10 / v138;
        let v141 = bp[((u32(p13)) * 4u + 72u) >> 4u][(((u32(p13)) * 4u + 72u) >> 2u) & 3u];
        let v142 = v139 * v141;
        let v143 = p11 + v142;
        let v144 = bp[((u32(p13)) * 4u + 96u) >> 4u][(((u32(p13)) * 4u + 96u) >> 2u) & 3u];
        let v145 = v139 * v144;
        let v146 = p12 + v145;
        continuing {
          let v147 = p13 - 1i;
          p10 = v140;
          p11 = v143;
          p12 = v146;
          p13 = v147;
        }
      }
      let v148 = bp[1][0];
      loop {
        if v101 {
          p14 = v101;
        } else {
          let v149 = (v100 == 2u);
          p14 = v149;
        }
        if p14 {
          p16 = 2u;
          break;
        }
        let v150 = (v100 == 6u);
        if v150 {
          p15 = v150;
        } else {
          let v151 = (v100 == 7u);
          p15 = v151;
        }
        if p15 {
          p16 = 1u;
          break;
        }
        let v152 = (v100 == 5u);
        if v152 {
          p16 = 8u;
          break;
        }
        p16 = 4u;
        break;
      }
      loop {
        let v153 = (p16 == 4u);
        if v153 {
          let v154 = p11 * 4u;
          let v155 = v154 >> 2u;
          let v156 = BA[(v155 * 4u) >> 2u];
          p17 = v156;
          break;
        }
        let v157 = (p16 == 2u);
        if v157 {
          let v158 = p11 >> 1u;
          let v159 = v158 * 4u;
          let v160 = v159 >> 2u;
          let v161 = BA[(v160 * 4u) >> 2u];
          let v162 = p11 & 1u;
          let v163 = v162 * 16u;
          let v164 = v163 & 31u;
          let v165 = v161 >> v164;
          let v166 = v165 & 65535u;
          p17 = v166;
          break;
        }
        let v167 = p11 >> 2u;
        let v168 = v167 * 4u;
        let v169 = v168 >> 2u;
        let v170 = BA[(v169 * 4u) >> 2u];
        let v171 = p11 & 3u;
        let v172 = v171 * 8u;
        let v173 = v172 & 31u;
        let v174 = v170 >> v173;
        let v175 = v174 & 255u;
        p17 = v175;
        break;
      }
      loop {
        if v101 {
          loop {
            let v176 = p17 & 32768u;
            let v177 = v176 << 16u;
            let v178 = p17 >> 10u;
            let v179 = v178 & 31u;
            let v180 = p17 & 1023u;
            let v181 = (v179 == 31u);
            if v181 {
              let v182 = v177 | 2139095040u;
              let v183 = v180 << 13u;
              let v184 = v182 | v183;
              let v185 = bitcast<f32>(v184);
              p18 = v185;
              break;
            }
            let v186 = (v179 == 0u);
            if v186 {
              let v187 = (v180 == 0u);
              if v187 {
                let v188 = bitcast<f32>(v177);
                p18 = v188;
                break;
              }
              let v189 = f32(v180);
              let v190 = v189 * 5.9604645E-8f;
              let v191 = bitcast<u32>(v190);
              let v192 = v191 | v177;
              let v193 = bitcast<f32>(v192);
              p18 = v193;
              break;
            }
            let v194 = v179 + 112u;
            let v195 = v194 << 23u;
            let v196 = v177 | v195;
            let v197 = v180 << 13u;
            let v198 = v196 | v197;
            let v199 = bitcast<f32>(v198);
            p18 = v199;
            break;
          }
          p19 = p18;
          break;
        }
        let v200 = (v100 == 2u);
        if v200 {
          let v201 = p17 << 16u;
          let v202 = bitcast<f32>(v201);
          p19 = v202;
          break;
        }
        let v203 = bitcast<f32>(p17);
        p19 = v203;
        break;
      }
      loop {
        if v101 {
          p20 = v101;
        } else {
          let v204 = (v100 == 2u);
          p20 = v204;
        }
        if p20 {
          p22 = 2u;
          break;
        }
        let v205 = (v100 == 6u);
        if v205 {
          p21 = v205;
        } else {
          let v206 = (v100 == 7u);
          p21 = v206;
        }
        if p21 {
          p22 = 1u;
          break;
        }
        let v207 = (v100 == 5u);
        if v207 {
          p22 = 8u;
          break;
        }
        p22 = 4u;
        break;
      }
      loop {
        let v208 = (p22 == 4u);
        if v208 {
          let v209 = p12 * 4u;
          let v210 = v209 >> 2u;
          let v211 = BB[(v210 * 4u) >> 2u];
          p23 = v211;
          break;
        }
        let v212 = (p22 == 2u);
        if v212 {
          let v213 = p12 >> 1u;
          let v214 = v213 * 4u;
          let v215 = v214 >> 2u;
          let v216 = BB[(v215 * 4u) >> 2u];
          let v217 = p12 & 1u;
          let v218 = v217 * 16u;
          let v219 = v218 & 31u;
          let v220 = v216 >> v219;
          let v221 = v220 & 65535u;
          p23 = v221;
          break;
        }
        let v222 = p12 >> 2u;
        let v223 = v222 * 4u;
        let v224 = v223 >> 2u;
        let v225 = BB[(v224 * 4u) >> 2u];
        let v226 = p12 & 3u;
        let v227 = v226 * 8u;
        let v228 = v227 & 31u;
        let v229 = v225 >> v228;
        let v230 = v229 & 255u;
        p23 = v230;
        break;
      }
      loop {
        if v101 {
          loop {
            let v231 = p23 & 32768u;
            let v232 = v231 << 16u;
            let v233 = p23 >> 10u;
            let v234 = v233 & 31u;
            let v235 = p23 & 1023u;
            let v236 = (v234 == 31u);
            if v236 {
              let v237 = v232 | 2139095040u;
              let v238 = v235 << 13u;
              let v239 = v237 | v238;
              let v240 = bitcast<f32>(v239);
              p24 = v240;
              break;
            }
            let v241 = (v234 == 0u);
            if v241 {
              let v242 = (v235 == 0u);
              if v242 {
                let v243 = bitcast<f32>(v232);
                p24 = v243;
                break;
              }
              let v244 = f32(v235);
              let v245 = v244 * 5.9604645E-8f;
              let v246 = bitcast<u32>(v245);
              let v247 = v246 | v232;
              let v248 = bitcast<f32>(v247);
              p24 = v248;
              break;
            }
            let v249 = v234 + 112u;
            let v250 = v249 << 23u;
            let v251 = v232 | v250;
            let v252 = v235 << 13u;
            let v253 = v251 | v252;
            let v254 = bitcast<f32>(v253);
            p24 = v254;
            break;
          }
          p25 = p24;
          break;
        }
        let v255 = (v100 == 2u);
        if v255 {
          let v256 = p23 << 16u;
          let v257 = bitcast<f32>(v256);
          p25 = v257;
          break;
        }
        let v258 = bitcast<f32>(p23);
        p25 = v258;
        break;
      }
      loop {
        switch v148 {
          case 0u: {
            let v259 = p19 + p25;
            p39 = v259;
            p40 = true;
          }
          case 1u: {
            let v260 = p19 - p25;
            p39 = v260;
            p40 = true;
          }
          case 2u: {
            let v261 = p19 * p25;
            p39 = v261;
            p40 = true;
          }
          case 3u: {
            let v262 = p19 / p25;
            p39 = v262;
            p40 = true;
          }
          case 4u: {
            loop {
              let v263 = (p25 == 0.0f);
              if v263 {
                p28 = v263;
              } else {
                let v264 = (p19 == 1.0f);
                p28 = v264;
              }
              if p28 {
                p38 = 1.0f;
                break;
              }
              let v265 = bitcast<u32>(p19);
              let v266 = v265 & 2139095040u;
              let v267 = (v266 == 2139095040u);
              if v267 {
                let v268 = v265 & 8388607u;
                let v269 = (v268 != 0u);
                p29 = v269;
              } else {
                p29 = v267;
              }
              if p29 {
                p31 = p29;
              } else {
                let v270 = bitcast<u32>(p25);
                let v271 = v270 & 2139095040u;
                let v272 = (v271 == 2139095040u);
                if v272 {
                  let v273 = v270 & 8388607u;
                  let v274 = (v273 != 0u);
                  p30 = v274;
                } else {
                  p30 = v272;
                }
                p31 = p30;
              }
              if p31 {
                p38 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v275 = floor(p25);
              let v276 = (p25 == v275);
              if v276 {
                let v277 = abs(p25);
                let v278 = (v277 < 16777216.0f);
                p32 = v278;
              } else {
                p32 = v276;
              }
              if p32 {
                let v279 = abs(p25);
                let v280 = v279 % 2.0f;
                let v281 = (v280 == 1.0f);
                p33 = v281;
              } else {
                p33 = p32;
              }
              let v282 = (p19 < 0.0f);
              if v282 {
                let v283 = !p32;
                if v283 {
                  p38 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v284 = -p19;
                let v285 = pow(v284, p25);
                if p33 {
                  let v286 = -v285;
                  p37 = v286;
                } else {
                  p37 = v285;
                }
                p38 = p37;
                break;
              }
              let v287 = (p19 == 0.0f);
              if v287 {
                let v288 = (p25 > 0.0f);
                if v288 {
                  if p33 {
                    p36 = p19;
                  } else {
                    p36 = 0.0f;
                  }
                  p38 = p36;
                  break;
                }
                if p33 {
                  let v289 = (v265 != 0u);
                  if v289 {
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
              let v290 = pow(p19, p25);
              p38 = v290;
              break;
            }
            p39 = p38;
            p40 = true;
          }
          case 5u: {
            let v291 = bitcast<u32>(p19);
            let v292 = v291 & 2139095040u;
            let v293 = (v292 == 2139095040u);
            if v293 {
              let v294 = v291 & 8388607u;
              let v295 = (v294 != 0u);
              p26 = v295;
            } else {
              p26 = v293;
            }
            if p26 {
              p39 = p19;
              p40 = true;
              break;
            }
            let v296 = bitcast<u32>(p25);
            let v297 = v296 & 2139095040u;
            let v298 = (v297 == 2139095040u);
            if v298 {
              let v299 = v296 & 8388607u;
              let v300 = (v299 != 0u);
              p27 = v300;
            } else {
              p27 = v298;
            }
            if p27 {
              p39 = p25;
              p40 = true;
              break;
            }
            let v301 = min(p19, p25);
            p39 = v301;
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
        let v302 = bitcast<u32>(p19);
        let v303 = v302 & 2139095040u;
        let v304 = (v303 == 2139095040u);
        if v304 {
          let v305 = v302 & 8388607u;
          let v306 = (v305 != 0u);
          p41 = v306;
        } else {
          p41 = v304;
        }
        if p41 {
          p43 = p19;
          break;
        }
        let v307 = bitcast<u32>(p25);
        let v308 = v307 & 2139095040u;
        let v309 = (v308 == 2139095040u);
        if v309 {
          let v310 = v307 & 8388607u;
          let v311 = (v310 != 0u);
          p42 = v311;
        } else {
          p42 = v309;
        }
        if p42 {
          p43 = p25;
          break;
        }
        let v312 = max(p19, p25);
        p43 = v312;
        break;
      }
      let v313 = bp[1][1];
      let v314 = (v313 != 255u);
      if v314 {
        loop {
          if v101 {
            loop {
              let v315 = bitcast<u32>(p43);
              let v316 = v315 >> 16u;
              let v317 = v316 & 32768u;
              let v318 = v315 & 2147483647u;
              let v319 = (v318 > 2139095040u);
              if v319 {
                let v320 = v317 | 32256u;
                p52 = v320;
                break;
              }
              let v321 = (v318 >= 1199566848u);
              if v321 {
                let v322 = v317 | 31744u;
                p52 = v322;
                break;
              }
              let v323 = (v318 < 855638017u);
              if v323 {
                p52 = v317;
                break;
              }
              let v324 = v318 >> 23u;
              let v325 = (v324 < 113u);
              if v325 {
                let v326 = v318 & 8388607u;
                let v327 = v326 | 8388608u;
                let v328 = 126u - v324;
                let v329 = v328 & 31u;
                let v330 = v327 >> v329;
                let v331 = 1u << v329;
                let v332 = v331 - 1u;
                let v333 = v327 & v332;
                let v334 = v328 - 1u;
                let v335 = v334 & 31u;
                let v336 = 1u << v335;
                let v337 = (v333 > v336);
                if v337 {
                  p50 = v337;
                } else {
                  let v338 = (v333 == v336);
                  if v338 {
                    let v339 = v330 & 1u;
                    let v340 = (v339 != 0u);
                    p49 = v340;
                  } else {
                    p49 = v338;
                  }
                  p50 = p49;
                }
                if p50 {
                  let v341 = v330 + 1u;
                  p51 = v341;
                } else {
                  p51 = v330;
                }
                let v342 = v317 | p51;
                p52 = v342;
                break;
              }
              let v343 = v318 & 8388607u;
              let v344 = v324 - 112u;
              let v345 = v344 << 10u;
              let v346 = v343 >> 13u;
              let v347 = v345 | v346;
              let v348 = v343 & 8191u;
              let v349 = (v348 > 4096u);
              if v349 {
                p47 = v349;
              } else {
                let v350 = (v348 == 4096u);
                if v350 {
                  let v351 = v347 & 1u;
                  let v352 = (v351 != 0u);
                  p46 = v352;
                } else {
                  p46 = v350;
                }
                p47 = p46;
              }
              if p47 {
                let v353 = v347 + 1u;
                p48 = v353;
              } else {
                p48 = v347;
              }
              let v354 = v317 | p48;
              p52 = v354;
              break;
            }
            p53 = p52;
            break;
          }
          let v355 = (v100 == 2u);
          if v355 {
            loop {
              let v356 = bitcast<u32>(p43);
              let v357 = v356 & 2139095040u;
              let v358 = (v357 == 2139095040u);
              if v358 {
                let v359 = v356 & 8388607u;
                let v360 = (v359 != 0u);
                p44 = v360;
              } else {
                p44 = v358;
              }
              if p44 {
                let v361 = v356 >> 16u;
                let v362 = v361 | 64u;
                let v363 = v362 & 65535u;
                p45 = v363;
                break;
              }
              let v364 = v356 + 32767u;
              let v365 = v356 >> 16u;
              let v366 = v365 & 1u;
              let v367 = v364 + v366;
              let v368 = v367 >> 16u;
              p45 = v368;
              break;
            }
            p53 = p45;
            break;
          }
          let v369 = bitcast<u32>(p43);
          p53 = v369;
          break;
        }
        loop {
          if v101 {
            loop {
              let v370 = p53 & 32768u;
              let v371 = v370 << 16u;
              let v372 = p53 >> 10u;
              let v373 = v372 & 31u;
              let v374 = p53 & 1023u;
              let v375 = (v373 == 31u);
              if v375 {
                let v376 = v371 | 2139095040u;
                let v377 = v374 << 13u;
                let v378 = v376 | v377;
                let v379 = bitcast<f32>(v378);
                p54 = v379;
                break;
              }
              let v380 = (v373 == 0u);
              if v380 {
                let v381 = (v374 == 0u);
                if v381 {
                  let v382 = bitcast<f32>(v371);
                  p54 = v382;
                  break;
                }
                let v383 = f32(v374);
                let v384 = v383 * 5.9604645E-8f;
                let v385 = bitcast<u32>(v384);
                let v386 = v385 | v371;
                let v387 = bitcast<f32>(v386);
                p54 = v387;
                break;
              }
              let v388 = v373 + 112u;
              let v389 = v388 << 23u;
              let v390 = v371 | v389;
              let v391 = v374 << 13u;
              let v392 = v390 | v391;
              let v393 = bitcast<f32>(v392);
              p54 = v393;
              break;
            }
            p55 = p54;
            break;
          }
          let v394 = (v100 == 2u);
          if v394 {
            let v395 = p53 << 16u;
            let v396 = bitcast<f32>(v395);
            p55 = v396;
            break;
          }
          let v397 = bitcast<f32>(p53);
          p55 = v397;
          break;
        }
        let v398 = bitcast<f32>(bp[1][2]);
        let v399 = bitcast<f32>(bp[1][3]);
        loop {
          switch v313 {
            case 1u: {
              let v400 = bitcast<u32>(p55);
              let v401 = v400 ^ 2147483648u;
              let v402 = bitcast<f32>(v401);
              p79 = v402;
              p80 = true;
            }
            case 2u: {
              let v403 = bitcast<u32>(p55);
              let v404 = v403 & 2147483647u;
              let v405 = bitcast<f32>(v404);
              p79 = v405;
              p80 = true;
            }
            case 3u: {
              let v406 = sqrt(p55);
              p79 = v406;
              p80 = true;
            }
            case 4u: {
              let v407 = 1.0f / p55;
              p79 = v407;
              p80 = true;
            }
            case 5u: {
              let v408 = exp(p55);
              p79 = v408;
              p80 = true;
            }
            case 6u: {
              let v409 = log(p55);
              p79 = v409;
              p80 = true;
            }
            case 7u: {
              let v410 = abs(p55);
              let v411 = min(v410, 20.0f);
              let v412 = -2.0f * v411;
              let v413 = exp(v412);
              let v414 = 1.0f - v413;
              let v415 = 1.0f + v413;
              let v416 = v414 / v415;
              let v417 = (p55 < 0.0f);
              if v417 {
                let v418 = -v416;
                p78 = v418;
              } else {
                let v419 = bitcast<u32>(p55);
                let v420 = v419 & 2139095040u;
                let v421 = (v420 == 2139095040u);
                if v421 {
                  let v422 = v419 & 8388607u;
                  let v423 = (v422 != 0u);
                  p76 = v423;
                } else {
                  p76 = v421;
                }
                if p76 {
                  p77 = p55;
                } else {
                  p77 = v416;
                }
                p78 = p77;
              }
              p79 = p78;
              p80 = true;
            }
            case 8u: {
              loop {
                let v424 = abs(p55);
                let v425 = (v424 >= 3.9f);
                if v425 {
                  let v426 = (p55 < 0.0f);
                  if v426 {
                    p74 = -1.0f;
                  } else {
                    p74 = 1.0f;
                  }
                  p75 = p74;
                  break;
                }
                let v427 = v424 * v424;
                p69 = v424;
                p70 = v424;
                p71 = 0u;
                loop {
                  let v428 = (p71 < 80u);
                  if !(v428) {
                    p72 = p70;
                    break;
                  }
                  let v429 = 2.0f * v427;
                  let v430 = p69 * v429;
                  let v431 = 2u * p71;
                  let v432 = v431 + 3u;
                  let v433 = f32(v432);
                  let v434 = v430 / v433;
                  let v435 = p70 + v434;
                  let v436 = v435 * 1E-8f;
                  let v437 = (v434 < v436);
                  if v437 {
                    p72 = v435;
                    break;
                  }
                  continuing {
                    let v438 = p71 + 1u;
                    p69 = v434;
                    p70 = v435;
                    p71 = v438;
                  }
                }
                let v439 = -v427;
                let v440 = exp(v439);
                let v441 = 1.1283792f * v440;
                let v442 = v441 * p72;
                let v443 = (p55 < 0.0f);
                if v443 {
                  let v444 = -v442;
                  p73 = v444;
                } else {
                  p73 = v442;
                }
                p75 = p73;
                break;
              }
              p79 = p75;
              p80 = true;
            }
            case 9u: {
              let v445 = -p55;
              let v446 = exp(v445);
              let v447 = 1.0f + v446;
              let v448 = 1.0f / v447;
              p79 = v448;
              p80 = true;
            }
            case 10u: {
              let v449 = bitcast<u32>(p55);
              let v450 = v449 & 2139095040u;
              let v451 = (v450 == 2139095040u);
              if v451 {
                let v452 = v449 & 8388607u;
                let v453 = (v452 != 0u);
                p67 = v453;
              } else {
                p67 = v451;
              }
              if p67 {
                p68 = p55;
              } else {
                let v454 = max(p55, 0.0f);
                p68 = v454;
              }
              p79 = p68;
              p80 = true;
            }
            case 11u: {
              let v455 = p55 * 0.70710677f;
              loop {
                let v456 = abs(v455);
                let v457 = (v456 >= 3.9f);
                if v457 {
                  let v458 = (v455 < 0.0f);
                  if v458 {
                    p65 = -1.0f;
                  } else {
                    p65 = 1.0f;
                  }
                  p66 = p65;
                  break;
                }
                let v459 = v456 * v456;
                p60 = v456;
                p61 = v456;
                p62 = 0u;
                loop {
                  let v460 = (p62 < 80u);
                  if !(v460) {
                    p63 = p61;
                    break;
                  }
                  let v461 = 2.0f * v459;
                  let v462 = p60 * v461;
                  let v463 = 2u * p62;
                  let v464 = v463 + 3u;
                  let v465 = f32(v464);
                  let v466 = v462 / v465;
                  let v467 = p61 + v466;
                  let v468 = v467 * 1E-8f;
                  let v469 = (v466 < v468);
                  if v469 {
                    p63 = v467;
                    break;
                  }
                  continuing {
                    let v470 = p62 + 1u;
                    p60 = v466;
                    p61 = v467;
                    p62 = v470;
                  }
                }
                let v471 = -v459;
                let v472 = exp(v471);
                let v473 = 1.1283792f * v472;
                let v474 = v473 * p63;
                let v475 = (v455 < 0.0f);
                if v475 {
                  let v476 = -v474;
                  p64 = v476;
                } else {
                  p64 = v474;
                }
                p66 = p64;
                break;
              }
              let v477 = 1.0f + p66;
              let v478 = p55 * 0.5f;
              let v479 = v478 * v477;
              p79 = v479;
              p80 = true;
            }
            case 12u: {
              let v480 = p55 * p55;
              let v481 = v480 * p55;
              let v482 = 0.044715f * v481;
              let v483 = p55 + v482;
              let v484 = 0.7978846f * v483;
              let v485 = abs(v484);
              let v486 = min(v485, 20.0f);
              let v487 = -2.0f * v486;
              let v488 = exp(v487);
              let v489 = 1.0f - v488;
              let v490 = 1.0f + v488;
              let v491 = v489 / v490;
              let v492 = (v484 < 0.0f);
              if v492 {
                let v493 = -v491;
                p59 = v493;
              } else {
                let v494 = bitcast<u32>(v484);
                let v495 = v494 & 2139095040u;
                let v496 = (v495 == 2139095040u);
                if v496 {
                  let v497 = v494 & 8388607u;
                  let v498 = (v497 != 0u);
                  p57 = v498;
                } else {
                  p57 = v496;
                }
                if p57 {
                  p58 = v484;
                } else {
                  p58 = v491;
                }
                p59 = p58;
              }
              let v499 = 1.0f + p59;
              let v500 = 0.5f * p55;
              let v501 = v500 * v499;
              p79 = v501;
              p80 = true;
            }
            case 13u: {
              let v502 = -p55;
              let v503 = exp(v502);
              let v504 = 1.0f + v503;
              let v505 = p55 / v504;
              p79 = v505;
              p80 = true;
            }
            case 14u: {
              let v506 = v398 * p55;
              let v507 = v506 + v399;
              let v508 = min(1.0f, v507);
              let v509 = max(0.0f, v508);
              p79 = v509;
              p80 = true;
            }
            case 15u: {
              let v510 = p55 / 6.0f;
              let v511 = v510 + 0.5f;
              let v512 = min(1.0f, v511);
              let v513 = max(0.0f, v512);
              let v514 = p55 * v513;
              p79 = v514;
              p80 = true;
            }
            case 16u: {
              let v515 = max(p55, v398);
              let v516 = min(v515, v399);
              p79 = v516;
              p80 = true;
            }
            case 17u: {
              let v517 = (p55 >= 0.0f);
              if v517 {
                p56 = p55;
              } else {
                let v518 = v398 * p55;
                p56 = v518;
              }
              p79 = p56;
              p80 = true;
            }
            default: {
              p79 = p5;
              p80 = false;
            }
          }
          if p80 {
            p81 = p79;
            break;
          }
          p81 = p55;
          break;
        }
        p82 = p81;
        p83 = p81;
      } else {
        p82 = p5;
        p83 = p43;
      }
      loop {
        if v101 {
          loop {
            let v519 = bitcast<u32>(p83);
            let v520 = v519 >> 16u;
            let v521 = v520 & 32768u;
            let v522 = v519 & 2147483647u;
            let v523 = (v522 > 2139095040u);
            if v523 {
              let v524 = v521 | 32256u;
              p92 = v524;
              break;
            }
            let v525 = (v522 >= 1199566848u);
            if v525 {
              let v526 = v521 | 31744u;
              p92 = v526;
              break;
            }
            let v527 = (v522 < 855638017u);
            if v527 {
              p92 = v521;
              break;
            }
            let v528 = v522 >> 23u;
            let v529 = (v528 < 113u);
            if v529 {
              let v530 = v522 & 8388607u;
              let v531 = v530 | 8388608u;
              let v532 = 126u - v528;
              let v533 = v532 & 31u;
              let v534 = v531 >> v533;
              let v535 = 1u << v533;
              let v536 = v535 - 1u;
              let v537 = v531 & v536;
              let v538 = v532 - 1u;
              let v539 = v538 & 31u;
              let v540 = 1u << v539;
              let v541 = (v537 > v540);
              if v541 {
                p90 = v541;
              } else {
                let v542 = (v537 == v540);
                if v542 {
                  let v543 = v534 & 1u;
                  let v544 = (v543 != 0u);
                  p89 = v544;
                } else {
                  p89 = v542;
                }
                p90 = p89;
              }
              if p90 {
                let v545 = v534 + 1u;
                p91 = v545;
              } else {
                p91 = v534;
              }
              let v546 = v521 | p91;
              p92 = v546;
              break;
            }
            let v547 = v522 & 8388607u;
            let v548 = v528 - 112u;
            let v549 = v548 << 10u;
            let v550 = v547 >> 13u;
            let v551 = v549 | v550;
            let v552 = v547 & 8191u;
            let v553 = (v552 > 4096u);
            if v553 {
              p87 = v553;
            } else {
              let v554 = (v552 == 4096u);
              if v554 {
                let v555 = v551 & 1u;
                let v556 = (v555 != 0u);
                p86 = v556;
              } else {
                p86 = v554;
              }
              p87 = p86;
            }
            if p87 {
              let v557 = v551 + 1u;
              p88 = v557;
            } else {
              p88 = v551;
            }
            let v558 = v521 | p88;
            p92 = v558;
            break;
          }
          p93 = p92;
          break;
        }
        let v559 = (v100 == 2u);
        if v559 {
          loop {
            let v560 = bitcast<u32>(p83);
            let v561 = v560 & 2139095040u;
            let v562 = (v561 == 2139095040u);
            if v562 {
              let v563 = v560 & 8388607u;
              let v564 = (v563 != 0u);
              p84 = v564;
            } else {
              p84 = v562;
            }
            if p84 {
              let v565 = v560 >> 16u;
              let v566 = v565 | 64u;
              let v567 = v566 & 65535u;
              p85 = v567;
              break;
            }
            let v568 = v560 + 32767u;
            let v569 = v560 >> 16u;
            let v570 = v569 & 1u;
            let v571 = v568 + v570;
            let v572 = v571 >> 16u;
            p85 = v572;
            break;
          }
          p93 = p85;
          break;
        }
        let v573 = bitcast<u32>(p83);
        p93 = v573;
        break;
      }
      if v122 {
        let v574 = p3 * 8u;
        let v575 = p8 * v574;
        let v576 = (p3 == 2u);
        if v576 {
          p94 = 65535u;
        } else {
          p94 = 255u;
        }
        let v577 = v575 & 31u;
        let v578 = p94 << v577;
        let v579 = ~v578;
        let v580 = p7 & v579;
        let v581 = p93 << v577;
        let v582 = v581 & v578;
        let v583 = v580 | v582;
        p95 = v583;
      } else {
        p95 = p93;
      }
      p96 = p82;
      p97 = p43;
      p98 = p95;
      continuing {
        v584 = p8 + 1u;
        p5 = p96;
        p6 = p97;
        p7 = p98;
        p8 = v584;
      }
    }
    let v585 = v117 * 4u;
    let v586 = v585 >> 2u;
    BO[(v586 * 4u) >> 2u] = p7;
    break;
  }
  return;
}
