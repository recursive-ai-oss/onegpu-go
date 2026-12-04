var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7f800000: u32 = 0x7f800000u;
var<private> kErfInv: array<f32, 80>;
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
  var v102: bool;
  var v581: u32;
  let v98 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v98;
  let v99 = a_EWBinary_gid;
  let v100 = a_EWBinary_tid;
  loop {
    let v101 = bp[2][0];
    loop {
      v102 = (v101 == 1u);
      if v102 {
        p1 = v102;
      } else {
        let v103 = (v101 == 2u);
        p1 = v103;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v104 = (v101 == 6u);
      if v104 {
        p2 = v104;
      } else {
        let v105 = (v101 == 7u);
        p2 = v105;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v106 = (v101 == 5u);
      if v106 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v107 = 4u / p3;
    let v108 = bp[2][1];
    let v109 = v99[1];
    let v110 = v109 * v108;
    let v111 = v99[0];
    let v112 = v110 + v111;
    let v113 = v112 * 256u;
    let v114 = v100[0];
    let v115 = v113 + v114;
    let v116 = bp[0][3];
    let v117 = v116 / v107;
    let v118 = v115 + v117;
    let v119 = v118 * v107;
    let v120 = bp[0][0];
    let v121 = v116 + v120;
    let v122 = (v119 >= v121);
    if v122 {
      break;
    }
    let v123 = (v107 > 1u);
    if v123 {
      let v124 = v118 * 4u;
      let v125 = v124 >> 2u;
      let v126 = BO[(v125 * 4u) >> 2u];
      p4 = v126;
    } else {
      p4 = 0u;
    }
    p5 = f32();
    p6 = f32();
    p7 = p4;
    p8 = 0u;
    loop {
      let v127 = (p8 < v107);
      if !(v127) {
        break;
      }
      let v128 = v119 + p8;
      let v129 = i32(v128);
      let v130 = i32(v116);
      let v131 = v129 - v130;
      let v132 = (v131 < 0i);
      if v132 {
        p9 = v132;
      } else {
        let v133 = i32(v120);
        let v134 = (v131 >= v133);
        p9 = v134;
      }
      if p9 {
        p96 = p5;
        p97 = p6;
        p98 = p7;
        continue;
      }
      let v135 = u32(v131);
      let v136 = bp[0][1];
      let v137 = bp[0][2];
      p10 = v135;
      p11 = v136;
      p12 = v137;
      p13 = 5i;
      loop {
        let v138 = (p13 >= 0i);
        if !(v138) {
          break;
        }
        let v139 = bp[((u32(p13)) * 4u + 48u) >> 4u][(((u32(p13)) * 4u + 48u) >> 2u) & 3u];
        let v140 = p10 % v139;
        let v141 = p10 / v139;
        let v142 = bp[((u32(p13)) * 4u + 72u) >> 4u][(((u32(p13)) * 4u + 72u) >> 2u) & 3u];
        let v143 = v140 * v142;
        let v144 = p11 + v143;
        let v145 = bp[((u32(p13)) * 4u + 96u) >> 4u][(((u32(p13)) * 4u + 96u) >> 2u) & 3u];
        let v146 = v140 * v145;
        let v147 = p12 + v146;
        continuing {
          let v148 = p13 - 1i;
          p10 = v141;
          p11 = v144;
          p12 = v147;
          p13 = v148;
        }
      }
      let v149 = bp[1][0];
      loop {
        if v102 {
          p14 = v102;
        } else {
          let v150 = (v101 == 2u);
          p14 = v150;
        }
        if p14 {
          p16 = 2u;
          break;
        }
        let v151 = (v101 == 6u);
        if v151 {
          p15 = v151;
        } else {
          let v152 = (v101 == 7u);
          p15 = v152;
        }
        if p15 {
          p16 = 1u;
          break;
        }
        let v153 = (v101 == 5u);
        if v153 {
          p16 = 8u;
          break;
        }
        p16 = 4u;
        break;
      }
      loop {
        let v154 = (p16 == 4u);
        if v154 {
          let v155 = p11 * 4u;
          let v156 = v155 >> 2u;
          let v157 = BA[(v156 * 4u) >> 2u];
          p17 = v157;
          break;
        }
        let v158 = (p16 == 2u);
        if v158 {
          let v159 = p11 >> 1u;
          let v160 = v159 * 4u;
          let v161 = v160 >> 2u;
          let v162 = BA[(v161 * 4u) >> 2u];
          let v163 = p11 & 1u;
          let v164 = v163 * 16u;
          let v165 = v164 & 31u;
          let v166 = v162 >> v165;
          let v167 = v166 & 65535u;
          p17 = v167;
          break;
        }
        let v168 = p11 >> 2u;
        let v169 = v168 * 4u;
        let v170 = v169 >> 2u;
        let v171 = BA[(v170 * 4u) >> 2u];
        let v172 = p11 & 3u;
        let v173 = v172 * 8u;
        let v174 = v173 & 31u;
        let v175 = v171 >> v174;
        let v176 = v175 & 255u;
        p17 = v176;
        break;
      }
      loop {
        if v102 {
          loop {
            let v177 = p17 & 32768u;
            let v178 = v177 << 16u;
            let v179 = p17 >> 10u;
            let v180 = v179 & 31u;
            let v181 = p17 & 1023u;
            let v182 = (v180 == 31u);
            if v182 {
              let v183 = v178 | 2139095040u;
              let v184 = v181 << 13u;
              let v185 = v183 | v184;
              let v186 = bitcast<f32>(v185);
              p18 = v186;
              break;
            }
            let v187 = (v180 == 0u);
            if v187 {
              let v188 = (v181 == 0u);
              if v188 {
                let v189 = bitcast<f32>(v178);
                p18 = v189;
                break;
              }
              let v190 = f32(v181);
              let v191 = v190 * 5.9604645E-8f;
              let v192 = bitcast<u32>(v191);
              let v193 = v192 | v178;
              let v194 = bitcast<f32>(v193);
              p18 = v194;
              break;
            }
            let v195 = v180 + 112u;
            let v196 = v195 << 23u;
            let v197 = v178 | v196;
            let v198 = v181 << 13u;
            let v199 = v197 | v198;
            let v200 = bitcast<f32>(v199);
            p18 = v200;
            break;
          }
          p19 = p18;
          break;
        }
        let v201 = (v101 == 2u);
        if v201 {
          let v202 = p17 << 16u;
          let v203 = bitcast<f32>(v202);
          p19 = v203;
          break;
        }
        let v204 = bitcast<f32>(p17);
        p19 = v204;
        break;
      }
      loop {
        if v102 {
          p20 = v102;
        } else {
          let v205 = (v101 == 2u);
          p20 = v205;
        }
        if p20 {
          p22 = 2u;
          break;
        }
        let v206 = (v101 == 6u);
        if v206 {
          p21 = v206;
        } else {
          let v207 = (v101 == 7u);
          p21 = v207;
        }
        if p21 {
          p22 = 1u;
          break;
        }
        let v208 = (v101 == 5u);
        if v208 {
          p22 = 8u;
          break;
        }
        p22 = 4u;
        break;
      }
      loop {
        let v209 = (p22 == 4u);
        if v209 {
          let v210 = p12 * 4u;
          let v211 = v210 >> 2u;
          let v212 = BB[(v211 * 4u) >> 2u];
          p23 = v212;
          break;
        }
        let v213 = (p22 == 2u);
        if v213 {
          let v214 = p12 >> 1u;
          let v215 = v214 * 4u;
          let v216 = v215 >> 2u;
          let v217 = BB[(v216 * 4u) >> 2u];
          let v218 = p12 & 1u;
          let v219 = v218 * 16u;
          let v220 = v219 & 31u;
          let v221 = v217 >> v220;
          let v222 = v221 & 65535u;
          p23 = v222;
          break;
        }
        let v223 = p12 >> 2u;
        let v224 = v223 * 4u;
        let v225 = v224 >> 2u;
        let v226 = BB[(v225 * 4u) >> 2u];
        let v227 = p12 & 3u;
        let v228 = v227 * 8u;
        let v229 = v228 & 31u;
        let v230 = v226 >> v229;
        let v231 = v230 & 255u;
        p23 = v231;
        break;
      }
      loop {
        if v102 {
          loop {
            let v232 = p23 & 32768u;
            let v233 = v232 << 16u;
            let v234 = p23 >> 10u;
            let v235 = v234 & 31u;
            let v236 = p23 & 1023u;
            let v237 = (v235 == 31u);
            if v237 {
              let v238 = v233 | 2139095040u;
              let v239 = v236 << 13u;
              let v240 = v238 | v239;
              let v241 = bitcast<f32>(v240);
              p24 = v241;
              break;
            }
            let v242 = (v235 == 0u);
            if v242 {
              let v243 = (v236 == 0u);
              if v243 {
                let v244 = bitcast<f32>(v233);
                p24 = v244;
                break;
              }
              let v245 = f32(v236);
              let v246 = v245 * 5.9604645E-8f;
              let v247 = bitcast<u32>(v246);
              let v248 = v247 | v233;
              let v249 = bitcast<f32>(v248);
              p24 = v249;
              break;
            }
            let v250 = v235 + 112u;
            let v251 = v250 << 23u;
            let v252 = v233 | v251;
            let v253 = v236 << 13u;
            let v254 = v252 | v253;
            let v255 = bitcast<f32>(v254);
            p24 = v255;
            break;
          }
          p25 = p24;
          break;
        }
        let v256 = (v101 == 2u);
        if v256 {
          let v257 = p23 << 16u;
          let v258 = bitcast<f32>(v257);
          p25 = v258;
          break;
        }
        let v259 = bitcast<f32>(p23);
        p25 = v259;
        break;
      }
      loop {
        switch v149 {
          case 0u: {
            let v260 = p19 + p25;
            p39 = v260;
            p40 = true;
          }
          case 1u: {
            let v261 = p19 - p25;
            p39 = v261;
            p40 = true;
          }
          case 2u: {
            let v262 = p19 * p25;
            p39 = v262;
            p40 = true;
          }
          case 3u: {
            let v263 = p19 / p25;
            p39 = v263;
            p40 = true;
          }
          case 4u: {
            loop {
              let v264 = (p25 == 0.0f);
              if v264 {
                p28 = v264;
              } else {
                let v265 = (p19 == 1.0f);
                p28 = v265;
              }
              if p28 {
                p38 = 1.0f;
                break;
              }
              let v266 = bitcast<u32>(p19);
              let v267 = v266 & 2139095040u;
              let v268 = (v267 == 2139095040u);
              if v268 {
                let v269 = v266 & 8388607u;
                let v270 = (v269 != 0u);
                p29 = v270;
              } else {
                p29 = v268;
              }
              if p29 {
                p31 = p29;
              } else {
                let v271 = bitcast<u32>(p25);
                let v272 = v271 & 2139095040u;
                let v273 = (v272 == 2139095040u);
                if v273 {
                  let v274 = v271 & 8388607u;
                  let v275 = (v274 != 0u);
                  p30 = v275;
                } else {
                  p30 = v273;
                }
                p31 = p30;
              }
              if p31 {
                p38 = bitcast<f32>(const_bits_7fc00000);
                break;
              }
              let v276 = floor(p25);
              let v277 = (p25 == v276);
              if v277 {
                let v278 = abs(p25);
                let v279 = (v278 < 16777216.0f);
                p32 = v279;
              } else {
                p32 = v277;
              }
              if p32 {
                let v280 = abs(p25);
                let v281 = v280 % 2.0f;
                let v282 = (v281 == 1.0f);
                p33 = v282;
              } else {
                p33 = p32;
              }
              let v283 = (p19 < 0.0f);
              if v283 {
                let v284 = !p32;
                if v284 {
                  p38 = bitcast<f32>(const_bits_7fc00000);
                  break;
                }
                let v285 = -p19;
                let v286 = pow(v285, p25);
                if p33 {
                  let v287 = -v286;
                  p37 = v287;
                } else {
                  p37 = v286;
                }
                p38 = p37;
                break;
              }
              let v288 = (p19 == 0.0f);
              if v288 {
                let v289 = (p25 > 0.0f);
                if v289 {
                  if p33 {
                    p36 = p19;
                  } else {
                    p36 = 0.0f;
                  }
                  p38 = p36;
                  break;
                }
                if p33 {
                  let v290 = (v266 != 0u);
                  if v290 {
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
              let v291 = pow(p19, p25);
              p38 = v291;
              break;
            }
            p39 = p38;
            p40 = true;
          }
          case 5u: {
            let v292 = bitcast<u32>(p19);
            let v293 = v292 & 2139095040u;
            let v294 = (v293 == 2139095040u);
            if v294 {
              let v295 = v292 & 8388607u;
              let v296 = (v295 != 0u);
              p26 = v296;
            } else {
              p26 = v294;
            }
            if p26 {
              p39 = p19;
              p40 = true;
              break;
            }
            let v297 = bitcast<u32>(p25);
            let v298 = v297 & 2139095040u;
            let v299 = (v298 == 2139095040u);
            if v299 {
              let v300 = v297 & 8388607u;
              let v301 = (v300 != 0u);
              p27 = v301;
            } else {
              p27 = v299;
            }
            if p27 {
              p39 = p25;
              p40 = true;
              break;
            }
            let v302 = min(p19, p25);
            p39 = v302;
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
        let v303 = bitcast<u32>(p19);
        let v304 = v303 & 2139095040u;
        let v305 = (v304 == 2139095040u);
        if v305 {
          let v306 = v303 & 8388607u;
          let v307 = (v306 != 0u);
          p41 = v307;
        } else {
          p41 = v305;
        }
        if p41 {
          p43 = p19;
          break;
        }
        let v308 = bitcast<u32>(p25);
        let v309 = v308 & 2139095040u;
        let v310 = (v309 == 2139095040u);
        if v310 {
          let v311 = v308 & 8388607u;
          let v312 = (v311 != 0u);
          p42 = v312;
        } else {
          p42 = v310;
        }
        if p42 {
          p43 = p25;
          break;
        }
        let v313 = max(p19, p25);
        p43 = v313;
        break;
      }
      let v314 = bp[1][1];
      let v315 = (v314 != 255u);
      if v315 {
        loop {
          if v102 {
            loop {
              let v316 = bitcast<u32>(p43);
              let v317 = v316 >> 16u;
              let v318 = v317 & 32768u;
              let v319 = v316 & 2147483647u;
              let v320 = (v319 > 2139095040u);
              if v320 {
                let v321 = v318 | 32256u;
                p52 = v321;
                break;
              }
              let v322 = (v319 >= 1199566848u);
              if v322 {
                let v323 = v318 | 31744u;
                p52 = v323;
                break;
              }
              let v324 = (v319 < 855638017u);
              if v324 {
                p52 = v318;
                break;
              }
              let v325 = v319 >> 23u;
              let v326 = (v325 < 113u);
              if v326 {
                let v327 = v319 & 8388607u;
                let v328 = v327 | 8388608u;
                let v329 = 126u - v325;
                let v330 = v329 & 31u;
                let v331 = v328 >> v330;
                let v332 = 1u << v330;
                let v333 = v332 - 1u;
                let v334 = v328 & v333;
                let v335 = v329 - 1u;
                let v336 = v335 & 31u;
                let v337 = 1u << v336;
                let v338 = (v334 > v337);
                if v338 {
                  p50 = v338;
                } else {
                  let v339 = (v334 == v337);
                  if v339 {
                    let v340 = v331 & 1u;
                    let v341 = (v340 != 0u);
                    p49 = v341;
                  } else {
                    p49 = v339;
                  }
                  p50 = p49;
                }
                if p50 {
                  let v342 = v331 + 1u;
                  p51 = v342;
                } else {
                  p51 = v331;
                }
                let v343 = v318 | p51;
                p52 = v343;
                break;
              }
              let v344 = v319 & 8388607u;
              let v345 = v325 - 112u;
              let v346 = v345 << 10u;
              let v347 = v344 >> 13u;
              let v348 = v346 | v347;
              let v349 = v344 & 8191u;
              let v350 = (v349 > 4096u);
              if v350 {
                p47 = v350;
              } else {
                let v351 = (v349 == 4096u);
                if v351 {
                  let v352 = v348 & 1u;
                  let v353 = (v352 != 0u);
                  p46 = v353;
                } else {
                  p46 = v351;
                }
                p47 = p46;
              }
              if p47 {
                let v354 = v348 + 1u;
                p48 = v354;
              } else {
                p48 = v348;
              }
              let v355 = v318 | p48;
              p52 = v355;
              break;
            }
            p53 = p52;
            break;
          }
          let v356 = (v101 == 2u);
          if v356 {
            loop {
              let v357 = bitcast<u32>(p43);
              let v358 = v357 & 2139095040u;
              let v359 = (v358 == 2139095040u);
              if v359 {
                let v360 = v357 & 8388607u;
                let v361 = (v360 != 0u);
                p44 = v361;
              } else {
                p44 = v359;
              }
              if p44 {
                let v362 = v357 >> 16u;
                let v363 = v362 | 64u;
                let v364 = v363 & 65535u;
                p45 = v364;
                break;
              }
              let v365 = v357 + 32767u;
              let v366 = v357 >> 16u;
              let v367 = v366 & 1u;
              let v368 = v365 + v367;
              let v369 = v368 >> 16u;
              p45 = v369;
              break;
            }
            p53 = p45;
            break;
          }
          let v370 = bitcast<u32>(p43);
          p53 = v370;
          break;
        }
        loop {
          if v102 {
            loop {
              let v371 = p53 & 32768u;
              let v372 = v371 << 16u;
              let v373 = p53 >> 10u;
              let v374 = v373 & 31u;
              let v375 = p53 & 1023u;
              let v376 = (v374 == 31u);
              if v376 {
                let v377 = v372 | 2139095040u;
                let v378 = v375 << 13u;
                let v379 = v377 | v378;
                let v380 = bitcast<f32>(v379);
                p54 = v380;
                break;
              }
              let v381 = (v374 == 0u);
              if v381 {
                let v382 = (v375 == 0u);
                if v382 {
                  let v383 = bitcast<f32>(v372);
                  p54 = v383;
                  break;
                }
                let v384 = f32(v375);
                let v385 = v384 * 5.9604645E-8f;
                let v386 = bitcast<u32>(v385);
                let v387 = v386 | v372;
                let v388 = bitcast<f32>(v387);
                p54 = v388;
                break;
              }
              let v389 = v374 + 112u;
              let v390 = v389 << 23u;
              let v391 = v372 | v390;
              let v392 = v375 << 13u;
              let v393 = v391 | v392;
              let v394 = bitcast<f32>(v393);
              p54 = v394;
              break;
            }
            p55 = p54;
            break;
          }
          let v395 = (v101 == 2u);
          if v395 {
            let v396 = p53 << 16u;
            let v397 = bitcast<f32>(v396);
            p55 = v397;
            break;
          }
          let v398 = bitcast<f32>(p53);
          p55 = v398;
          break;
        }
        let v399 = bitcast<f32>(bp[1][2]);
        let v400 = bitcast<f32>(bp[1][3]);
        loop {
          switch v314 {
            case 1u: {
              let v401 = bitcast<u32>(p55);
              let v402 = v401 ^ 2147483648u;
              let v403 = bitcast<f32>(v402);
              p79 = v403;
              p80 = true;
            }
            case 2u: {
              let v404 = bitcast<u32>(p55);
              let v405 = v404 & 2147483647u;
              let v406 = bitcast<f32>(v405);
              p79 = v406;
              p80 = true;
            }
            case 3u: {
              let v407 = sqrt(p55);
              p79 = v407;
              p80 = true;
            }
            case 4u: {
              let v408 = 1.0f / p55;
              p79 = v408;
              p80 = true;
            }
            case 5u: {
              let v409 = exp(p55);
              p79 = v409;
              p80 = true;
            }
            case 6u: {
              let v410 = log(p55);
              p79 = v410;
              p80 = true;
            }
            case 7u: {
              let v411 = abs(p55);
              let v412 = min(v411, 20.0f);
              let v413 = -2.0f * v412;
              let v414 = exp(v413);
              let v415 = 1.0f - v414;
              let v416 = 1.0f + v414;
              let v417 = v415 / v416;
              let v418 = (p55 < 0.0f);
              if v418 {
                let v419 = -v417;
                p78 = v419;
              } else {
                let v420 = bitcast<u32>(p55);
                let v421 = v420 & 2139095040u;
                let v422 = (v421 == 2139095040u);
                if v422 {
                  let v423 = v420 & 8388607u;
                  let v424 = (v423 != 0u);
                  p76 = v424;
                } else {
                  p76 = v422;
                }
                if p76 {
                  p77 = p55;
                } else {
                  p77 = v417;
                }
                p78 = p77;
              }
              p79 = p78;
              p80 = true;
            }
            case 8u: {
              loop {
                let v425 = abs(p55);
                let v426 = (v425 >= 3.9f);
                if v426 {
                  let v427 = (p55 < 0.0f);
                  if v427 {
                    p74 = -1.0f;
                  } else {
                    p74 = 1.0f;
                  }
                  p75 = p74;
                  break;
                }
                let v428 = v425 * v425;
                let v429 = 2.0f * v428;
                p69 = v425;
                p70 = v425;
                p71 = 0u;
                loop {
                  let v430 = (p71 < 80u);
                  if !(v430) {
                    p72 = p70;
                    break;
                  }
                  let v431 = p69 * v429;
                  let v432 = kErfInv[p71];
                  let v433 = v431 * v432;
                  let v434 = p70 + v433;
                  let v435 = v434 * 1E-8f;
                  let v436 = (v433 < v435);
                  if v436 {
                    p72 = v434;
                    break;
                  }
                  continuing {
                    let v437 = p71 + 1u;
                    p69 = v433;
                    p70 = v434;
                    p71 = v437;
                  }
                }
                let v438 = -v428;
                let v439 = exp(v438);
                let v440 = 1.1283792f * v439;
                let v441 = v440 * p72;
                let v442 = (p55 < 0.0f);
                if v442 {
                  let v443 = -v441;
                  p73 = v443;
                } else {
                  p73 = v441;
                }
                p75 = p73;
                break;
              }
              p79 = p75;
              p80 = true;
            }
            case 9u: {
              let v444 = -p55;
              let v445 = exp(v444);
              let v446 = 1.0f + v445;
              let v447 = 1.0f / v446;
              p79 = v447;
              p80 = true;
            }
            case 10u: {
              let v448 = bitcast<u32>(p55);
              let v449 = v448 & 2139095040u;
              let v450 = (v449 == 2139095040u);
              if v450 {
                let v451 = v448 & 8388607u;
                let v452 = (v451 != 0u);
                p67 = v452;
              } else {
                p67 = v450;
              }
              if p67 {
                p68 = p55;
              } else {
                let v453 = max(p55, 0.0f);
                p68 = v453;
              }
              p79 = p68;
              p80 = true;
            }
            case 11u: {
              let v454 = p55 * 0.70710677f;
              loop {
                let v455 = abs(v454);
                let v456 = (v455 >= 3.9f);
                if v456 {
                  let v457 = (v454 < 0.0f);
                  if v457 {
                    p65 = -1.0f;
                  } else {
                    p65 = 1.0f;
                  }
                  p66 = p65;
                  break;
                }
                let v458 = v455 * v455;
                let v459 = 2.0f * v458;
                p60 = v455;
                p61 = v455;
                p62 = 0u;
                loop {
                  let v460 = (p62 < 80u);
                  if !(v460) {
                    p63 = p61;
                    break;
                  }
                  let v461 = p60 * v459;
                  let v462 = kErfInv[p62];
                  let v463 = v461 * v462;
                  let v464 = p61 + v463;
                  let v465 = v464 * 1E-8f;
                  let v466 = (v463 < v465);
                  if v466 {
                    p63 = v464;
                    break;
                  }
                  continuing {
                    let v467 = p62 + 1u;
                    p60 = v463;
                    p61 = v464;
                    p62 = v467;
                  }
                }
                let v468 = -v458;
                let v469 = exp(v468);
                let v470 = 1.1283792f * v469;
                let v471 = v470 * p63;
                let v472 = (v454 < 0.0f);
                if v472 {
                  let v473 = -v471;
                  p64 = v473;
                } else {
                  p64 = v471;
                }
                p66 = p64;
                break;
              }
              let v474 = 1.0f + p66;
              let v475 = p55 * 0.5f;
              let v476 = v475 * v474;
              p79 = v476;
              p80 = true;
            }
            case 12u: {
              let v477 = p55 * p55;
              let v478 = v477 * p55;
              let v479 = 0.044715f * v478;
              let v480 = p55 + v479;
              let v481 = 0.7978846f * v480;
              let v482 = abs(v481);
              let v483 = min(v482, 20.0f);
              let v484 = -2.0f * v483;
              let v485 = exp(v484);
              let v486 = 1.0f - v485;
              let v487 = 1.0f + v485;
              let v488 = v486 / v487;
              let v489 = (v481 < 0.0f);
              if v489 {
                let v490 = -v488;
                p59 = v490;
              } else {
                let v491 = bitcast<u32>(v481);
                let v492 = v491 & 2139095040u;
                let v493 = (v492 == 2139095040u);
                if v493 {
                  let v494 = v491 & 8388607u;
                  let v495 = (v494 != 0u);
                  p57 = v495;
                } else {
                  p57 = v493;
                }
                if p57 {
                  p58 = v481;
                } else {
                  p58 = v488;
                }
                p59 = p58;
              }
              let v496 = 1.0f + p59;
              let v497 = 0.5f * p55;
              let v498 = v497 * v496;
              p79 = v498;
              p80 = true;
            }
            case 13u: {
              let v499 = -p55;
              let v500 = exp(v499);
              let v501 = 1.0f + v500;
              let v502 = p55 / v501;
              p79 = v502;
              p80 = true;
            }
            case 14u: {
              let v503 = v399 * p55;
              let v504 = v503 + v400;
              let v505 = min(1.0f, v504);
              let v506 = max(0.0f, v505);
              p79 = v506;
              p80 = true;
            }
            case 15u: {
              let v507 = p55 / 6.0f;
              let v508 = v507 + 0.5f;
              let v509 = min(1.0f, v508);
              let v510 = max(0.0f, v509);
              let v511 = p55 * v510;
              p79 = v511;
              p80 = true;
            }
            case 16u: {
              let v512 = max(p55, v399);
              let v513 = min(v512, v400);
              p79 = v513;
              p80 = true;
            }
            case 17u: {
              let v514 = (p55 >= 0.0f);
              if v514 {
                p56 = p55;
              } else {
                let v515 = v399 * p55;
                p56 = v515;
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
        if v102 {
          loop {
            let v516 = bitcast<u32>(p83);
            let v517 = v516 >> 16u;
            let v518 = v517 & 32768u;
            let v519 = v516 & 2147483647u;
            let v520 = (v519 > 2139095040u);
            if v520 {
              let v521 = v518 | 32256u;
              p92 = v521;
              break;
            }
            let v522 = (v519 >= 1199566848u);
            if v522 {
              let v523 = v518 | 31744u;
              p92 = v523;
              break;
            }
            let v524 = (v519 < 855638017u);
            if v524 {
              p92 = v518;
              break;
            }
            let v525 = v519 >> 23u;
            let v526 = (v525 < 113u);
            if v526 {
              let v527 = v519 & 8388607u;
              let v528 = v527 | 8388608u;
              let v529 = 126u - v525;
              let v530 = v529 & 31u;
              let v531 = v528 >> v530;
              let v532 = 1u << v530;
              let v533 = v532 - 1u;
              let v534 = v528 & v533;
              let v535 = v529 - 1u;
              let v536 = v535 & 31u;
              let v537 = 1u << v536;
              let v538 = (v534 > v537);
              if v538 {
                p90 = v538;
              } else {
                let v539 = (v534 == v537);
                if v539 {
                  let v540 = v531 & 1u;
                  let v541 = (v540 != 0u);
                  p89 = v541;
                } else {
                  p89 = v539;
                }
                p90 = p89;
              }
              if p90 {
                let v542 = v531 + 1u;
                p91 = v542;
              } else {
                p91 = v531;
              }
              let v543 = v518 | p91;
              p92 = v543;
              break;
            }
            let v544 = v519 & 8388607u;
            let v545 = v525 - 112u;
            let v546 = v545 << 10u;
            let v547 = v544 >> 13u;
            let v548 = v546 | v547;
            let v549 = v544 & 8191u;
            let v550 = (v549 > 4096u);
            if v550 {
              p87 = v550;
            } else {
              let v551 = (v549 == 4096u);
              if v551 {
                let v552 = v548 & 1u;
                let v553 = (v552 != 0u);
                p86 = v553;
              } else {
                p86 = v551;
              }
              p87 = p86;
            }
            if p87 {
              let v554 = v548 + 1u;
              p88 = v554;
            } else {
              p88 = v548;
            }
            let v555 = v518 | p88;
            p92 = v555;
            break;
          }
          p93 = p92;
          break;
        }
        let v556 = (v101 == 2u);
        if v556 {
          loop {
            let v557 = bitcast<u32>(p83);
            let v558 = v557 & 2139095040u;
            let v559 = (v558 == 2139095040u);
            if v559 {
              let v560 = v557 & 8388607u;
              let v561 = (v560 != 0u);
              p84 = v561;
            } else {
              p84 = v559;
            }
            if p84 {
              let v562 = v557 >> 16u;
              let v563 = v562 | 64u;
              let v564 = v563 & 65535u;
              p85 = v564;
              break;
            }
            let v565 = v557 + 32767u;
            let v566 = v557 >> 16u;
            let v567 = v566 & 1u;
            let v568 = v565 + v567;
            let v569 = v568 >> 16u;
            p85 = v569;
            break;
          }
          p93 = p85;
          break;
        }
        let v570 = bitcast<u32>(p83);
        p93 = v570;
        break;
      }
      if v123 {
        let v571 = p3 * 8u;
        let v572 = p8 * v571;
        let v573 = (p3 == 2u);
        if v573 {
          p94 = 65535u;
        } else {
          p94 = 255u;
        }
        let v574 = v572 & 31u;
        let v575 = p94 << v574;
        let v576 = ~v575;
        let v577 = p7 & v576;
        let v578 = p93 << v574;
        let v579 = v578 & v575;
        let v580 = v577 | v579;
        p95 = v580;
      } else {
        p95 = p93;
      }
      p96 = p82;
      p97 = p43;
      p98 = p95;
      continuing {
        v581 = p8 + 1u;
        p5 = p96;
        p6 = p97;
        p7 = p98;
        p8 = v581;
      }
    }
    let v582 = v118 * 4u;
    let v583 = v582 >> 2u;
    BO[(v583 * 4u) >> 2u] = p7;
    break;
  }
  return;
}
