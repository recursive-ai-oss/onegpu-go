var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7f800000: u32 = 0x7f800000u;
@group(0) @binding(3) var<uniform> rp: array<vec4<u32>, 7>;
var<workgroup> rsh: array<f32, 256>;
@group(0) @binding(0) var<storage, read_write> RX: array<u32>;
@group(0) @binding(1) var<storage, read_write> RP: array<u32>;
@group(0) @binding(2) var<storage, read_write> RO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn RdPartial(@builtin(workgroup_id) a_RdPartial_gid: vec3<u32>, @builtin(local_invocation_id) a_RdPartial_tid: vec3<u32>) {
  var p1: bool;
  var p2: bool;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: bool;
  var p8: u32;
  var p9: u32;
  var p10: u32;
  var p11: i32;
  var p12: f32;
  var p13: f32;
  var p14: u32;
  var p15: u32;
  var p16: bool;
  var p17: bool;
  var p18: bool;
  var p19: f32;
  var p20: f32;
  var p21: u32;
  var p22: u32;
  var p23: i32;
  var p24: bool;
  var p25: bool;
  var p26: u32;
  var p27: u32;
  var p28: f32;
  var p29: f32;
  var p30: bool;
  var p31: f32;
  var p32: bool;
  var p33: bool;
  var p34: bool;
  var p35: f32;
  var p36: f32;
  var p37: f32;
  var p38: bool;
  var p39: u32;
  var p40: bool;
  var p41: bool;
  var p42: u32;
  var p43: bool;
  var p44: bool;
  var p45: u32;
  var p46: u32;
  var p47: u32;
  var p48: u32;
  var p49: u32;
  var p50: u32;
  var p51: u32;
  var p52: u32;
  var p53: i32;
  var p54: f32;
  var p55: f32;
  var p56: u32;
  var p57: u32;
  var p58: bool;
  var p59: bool;
  var p60: bool;
  var p61: f32;
  var p62: f32;
  var p63: u32;
  var p64: u32;
  var p65: i32;
  var p66: bool;
  var p67: bool;
  var p68: u32;
  var p69: u32;
  var p70: f32;
  var p71: f32;
  var p72: bool;
  var p73: f32;
  var p74: bool;
  var p75: bool;
  var p76: bool;
  var p77: f32;
  var p78: f32;
  var v106: bool;
  var v121: bool;
  var v231: bool;
  var v267: bool;
  let v78 = a_RdPartial_gid;
  let v79 = a_RdPartial_tid;
  loop {
    let v80 = v78[1];
    let v81 = rp[2][1];
    let v82 = v80 * v81;
    let v83 = v78[0];
    let v84 = v82 + v83;
    let v85 = v79[0];
    let v86 = rp[1][2];
    let v87 = (v86 > 1u);
    if v87 {
      let v88 = v84 / v86;
      let v89 = v84 % v86;
      let v90 = rp[1][3];
      let v91 = v89 * v90;
      let v92 = rp[1][1];
      let v93 = v91 + v90;
      let v94 = min(v92, v93);
      let v95 = rp[0][2];
      p51 = v88;
      p52 = 0u;
      p53 = 3i;
      loop {
        let v96 = (p53 >= 0i);
        if !(v96) {
          break;
        }
        let v97 = rp[((u32(p53)) * 4u + 48u) >> 4u][(((u32(p53)) * 4u + 48u) >> 2u) & 3u];
        let v98 = p51 % v97;
        let v99 = rp[((u32(p53)) * 4u + 64u) >> 4u][(((u32(p53)) * 4u + 64u) >> 2u) & 3u];
        let v100 = v98 * v99;
        let v101 = p52 + v100;
        let v102 = p51 / v97;
        continuing {
          let v103 = p53 - 1i;
          p51 = v102;
          p52 = v101;
          p53 = v103;
        }
      }
      let v104 = v95 + p52;
      let v105 = rp[0][0];
      loop {
        v106 = (v105 == 4u);
        if v106 {
          p54 = 1.0f;
          break;
        }
        let v107 = (v105 == 2u);
        if v107 {
          p54 = bitcast<f32>(const_bits_ff800000);
          break;
        }
        let v108 = (v105 == 3u);
        if v108 {
          p54 = bitcast<f32>(const_bits_7f800000);
          break;
        }
        p54 = 0.0f;
        break;
      }
      let v109 = v91 + v85;
      p55 = p54;
      p56 = v109;
      loop {
        let v110 = (p56 < v94);
        if !(v110) {
          break;
        }
        let v111 = rp[0][1];
        p63 = p56;
        p64 = 0u;
        p65 = 3i;
        loop {
          let v112 = (p65 >= 0i);
          if !(v112) {
            break;
          }
          let v113 = rp[((u32(p65)) * 4u + 80u) >> 4u][(((u32(p65)) * 4u + 80u) >> 2u) & 3u];
          let v114 = p63 % v113;
          let v115 = rp[((u32(p65)) * 4u + 96u) >> 4u][(((u32(p65)) * 4u + 96u) >> 2u) & 3u];
          let v116 = v114 * v115;
          let v117 = p64 + v116;
          let v118 = p63 / v113;
          continuing {
            let v119 = p65 - 1i;
            p63 = v118;
            p64 = v117;
            p65 = v119;
          }
        }
        let v120 = v104 + p64;
        loop {
          v121 = (v111 == 1u);
          if v121 {
            p66 = v121;
          } else {
            let v122 = (v111 == 2u);
            p66 = v122;
          }
          if p66 {
            p68 = 2u;
            break;
          }
          let v123 = (v111 == 6u);
          if v123 {
            p67 = v123;
          } else {
            let v124 = (v111 == 7u);
            p67 = v124;
          }
          if p67 {
            p68 = 1u;
            break;
          }
          let v125 = (v111 == 5u);
          if v125 {
            p68 = 8u;
            break;
          }
          p68 = 4u;
          break;
        }
        loop {
          let v126 = (p68 == 4u);
          if v126 {
            let v127 = v120 * 4u;
            let v128 = v127 >> 2u;
            let v129 = RX[(v128 * 4u) >> 2u];
            p69 = v129;
            break;
          }
          let v130 = (p68 == 2u);
          if v130 {
            let v131 = v120 >> 1u;
            let v132 = v131 * 4u;
            let v133 = v132 >> 2u;
            let v134 = RX[(v133 * 4u) >> 2u];
            let v135 = v120 & 1u;
            let v136 = v135 * 16u;
            let v137 = v136 & 31u;
            let v138 = v134 >> v137;
            let v139 = v138 & 65535u;
            p69 = v139;
            break;
          }
          let v140 = v120 >> 2u;
          let v141 = v140 * 4u;
          let v142 = v141 >> 2u;
          let v143 = RX[(v142 * 4u) >> 2u];
          let v144 = v120 & 3u;
          let v145 = v144 * 8u;
          let v146 = v145 & 31u;
          let v147 = v143 >> v146;
          let v148 = v147 & 255u;
          p69 = v148;
          break;
        }
        loop {
          if v121 {
            loop {
              let v149 = p69 & 32768u;
              let v150 = v149 << 16u;
              let v151 = p69 >> 10u;
              let v152 = v151 & 31u;
              let v153 = p69 & 1023u;
              let v154 = (v152 == 31u);
              if v154 {
                let v155 = v150 | 2139095040u;
                let v156 = v153 << 13u;
                let v157 = v155 | v156;
                let v158 = bitcast<f32>(v157);
                p70 = v158;
                break;
              }
              let v159 = (v152 == 0u);
              if v159 {
                let v160 = (v153 == 0u);
                if v160 {
                  let v161 = bitcast<f32>(v150);
                  p70 = v161;
                  break;
                }
                let v162 = f32(v153);
                let v163 = v162 * 5.9604645E-8f;
                let v164 = bitcast<u32>(v163);
                let v165 = v164 | v150;
                let v166 = bitcast<f32>(v165);
                p70 = v166;
                break;
              }
              let v167 = v152 + 112u;
              let v168 = v167 << 23u;
              let v169 = v150 | v168;
              let v170 = v153 << 13u;
              let v171 = v169 | v170;
              let v172 = bitcast<f32>(v171);
              p70 = v172;
              break;
            }
            p71 = p70;
            break;
          }
          let v173 = (v111 == 2u);
          if v173 {
            let v174 = p69 << 16u;
            let v175 = bitcast<f32>(v174);
            p71 = v175;
            break;
          }
          let v176 = bitcast<f32>(p69);
          p71 = v176;
          break;
        }
        loop {
          let v177 = (v105 == 5u);
          if v177 {
            let v178 = bitcast<u32>(p71);
            let v179 = v178 & 2147483647u;
            let v180 = bitcast<f32>(v179);
            p73 = v180;
            break;
          }
          let v181 = (v105 == 6u);
          if v181 {
            p72 = v181;
          } else {
            let v182 = (v105 == 7u);
            p72 = v182;
          }
          if p72 {
            let v183 = p71 * p71;
            p73 = v183;
            break;
          }
          p73 = p71;
          break;
        }
        loop {
          if v106 {
            let v184 = p55 * p73;
            p78 = v184;
            break;
          }
          let v185 = (v105 == 2u);
          if v185 {
            p74 = v185;
          } else {
            let v186 = (v105 == 3u);
            p74 = v186;
          }
          if p74 {
            let v187 = bitcast<u32>(p55);
            let v188 = v187 & 2139095040u;
            let v189 = (v188 == 2139095040u);
            if v189 {
              let v190 = v187 & 8388607u;
              let v191 = (v190 != 0u);
              p75 = v191;
            } else {
              p75 = v189;
            }
            if p75 {
              p78 = p55;
              break;
            }
            let v192 = bitcast<u32>(p73);
            let v193 = v192 & 2139095040u;
            let v194 = (v193 == 2139095040u);
            if v194 {
              let v195 = v192 & 8388607u;
              let v196 = (v195 != 0u);
              p76 = v196;
            } else {
              p76 = v194;
            }
            if p76 {
              p78 = p73;
              break;
            }
            if v185 {
              let v197 = max(p55, p73);
              p77 = v197;
            } else {
              let v198 = min(p55, p73);
              p77 = v198;
            }
            p78 = p77;
            break;
          }
          let v199 = p55 + p73;
          p78 = v199;
          break;
        }
        continuing {
          let v200 = p56 + 256u;
          p55 = p78;
          p56 = v200;
        }
      }
      rsh[v85] = p55;
      workgroupBarrier();
      p57 = 128u;
      loop {
        let v201 = (p57 > 0u);
        if !(v201) {
          break;
        }
        let v202 = (v85 < p57);
        if v202 {
          let v203 = rsh[v85];
          let v204 = v85 + p57;
          let v205 = rsh[v204];
          loop {
            if v106 {
              let v206 = v203 * v205;
              p62 = v206;
              break;
            }
            let v207 = (v105 == 2u);
            if v207 {
              p58 = v207;
            } else {
              let v208 = (v105 == 3u);
              p58 = v208;
            }
            if p58 {
              let v209 = bitcast<u32>(v203);
              let v210 = v209 & 2139095040u;
              let v211 = (v210 == 2139095040u);
              if v211 {
                let v212 = v209 & 8388607u;
                let v213 = (v212 != 0u);
                p59 = v213;
              } else {
                p59 = v211;
              }
              if p59 {
                p62 = v203;
                break;
              }
              let v214 = bitcast<u32>(v205);
              let v215 = v214 & 2139095040u;
              let v216 = (v215 == 2139095040u);
              if v216 {
                let v217 = v214 & 8388607u;
                let v218 = (v217 != 0u);
                p60 = v218;
              } else {
                p60 = v216;
              }
              if p60 {
                p62 = v205;
                break;
              }
              if v207 {
                let v219 = max(v203, v205);
                p61 = v219;
              } else {
                let v220 = min(v203, v205);
                p61 = v220;
              }
              p62 = p61;
              break;
            }
            let v221 = v203 + v205;
            p62 = v221;
            break;
          }
          rsh[v85] = p62;
        }
        workgroupBarrier();
        continuing {
          let v222 = p57 >> 1u;
          p57 = v222;
        }
      }
      let v223 = rsh[0];
      workgroupBarrier();
      let v224 = (v85 == 0u);
      if v224 {
        let v225 = rp[2][0];
        let v226 = v225 + v84;
        let v227 = v226 * 4u;
        let v228 = v227 >> 2u;
        let v229 = bitcast<u32>(v223);
        RP[(v228 * 4u) >> 2u] = v229;
      }
      break;
    }
    let v230 = rp[0][1];
    loop {
      v231 = (v230 == 1u);
      if v231 {
        p1 = v231;
      } else {
        let v232 = (v230 == 2u);
        p1 = v232;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v233 = (v230 == 6u);
      if v233 {
        p2 = v233;
      } else {
        let v234 = (v230 == 7u);
        p2 = v234;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v235 = (v230 == 5u);
      if v235 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v236 = 4u / p3;
    let v237 = rp[0][3];
    let v238 = v237 / v236;
    let v239 = v84 + v238;
    let v240 = (v236 > 1u);
    if v240 {
      let v241 = v239 * 4u;
      let v242 = v241 >> 2u;
      let v243 = RO[(v242 * 4u) >> 2u];
      p4 = v243;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v244 = (p6 < v236);
      if !(v244) {
        break;
      }
      let v245 = v239 * v236;
      let v246 = v245 + p6;
      let v247 = i32(v246);
      let v248 = i32(v237);
      let v249 = v247 - v248;
      let v250 = (v249 >= 0i);
      if v250 {
        let v251 = rp[1][0];
        let v252 = i32(v251);
        let v253 = (v249 < v252);
        p7 = v253;
      } else {
        p7 = v250;
      }
      if p7 {
        let v254 = u32(v249);
        p8 = v254;
      } else {
        p8 = 0u;
      }
      let v255 = rp[1][1];
      let v256 = rp[0][2];
      p9 = p8;
      p10 = 0u;
      p11 = 3i;
      loop {
        let v257 = (p11 >= 0i);
        if !(v257) {
          break;
        }
        let v258 = rp[((u32(p11)) * 4u + 48u) >> 4u][(((u32(p11)) * 4u + 48u) >> 2u) & 3u];
        let v259 = p9 % v258;
        let v260 = rp[((u32(p11)) * 4u + 64u) >> 4u][(((u32(p11)) * 4u + 64u) >> 2u) & 3u];
        let v261 = v259 * v260;
        let v262 = p10 + v261;
        let v263 = p9 / v258;
        continuing {
          let v264 = p11 - 1i;
          p9 = v263;
          p10 = v262;
          p11 = v264;
        }
      }
      let v265 = v256 + p10;
      let v266 = rp[0][0];
      loop {
        v267 = (v266 == 4u);
        if v267 {
          p12 = 1.0f;
          break;
        }
        let v268 = (v266 == 2u);
        if v268 {
          p12 = bitcast<f32>(const_bits_ff800000);
          break;
        }
        let v269 = (v266 == 3u);
        if v269 {
          p12 = bitcast<f32>(const_bits_7f800000);
          break;
        }
        p12 = 0.0f;
        break;
      }
      p13 = p12;
      p14 = v85;
      loop {
        let v270 = (p14 < v255);
        if !(v270) {
          break;
        }
        p21 = p14;
        p22 = 0u;
        p23 = 3i;
        loop {
          let v271 = (p23 >= 0i);
          if !(v271) {
            break;
          }
          let v272 = rp[((u32(p23)) * 4u + 80u) >> 4u][(((u32(p23)) * 4u + 80u) >> 2u) & 3u];
          let v273 = p21 % v272;
          let v274 = rp[((u32(p23)) * 4u + 96u) >> 4u][(((u32(p23)) * 4u + 96u) >> 2u) & 3u];
          let v275 = v273 * v274;
          let v276 = p22 + v275;
          let v277 = p21 / v272;
          continuing {
            let v278 = p23 - 1i;
            p21 = v277;
            p22 = v276;
            p23 = v278;
          }
        }
        let v279 = v265 + p22;
        loop {
          if v231 {
            p24 = v231;
          } else {
            let v280 = (v230 == 2u);
            p24 = v280;
          }
          if p24 {
            p26 = 2u;
            break;
          }
          let v281 = (v230 == 6u);
          if v281 {
            p25 = v281;
          } else {
            let v282 = (v230 == 7u);
            p25 = v282;
          }
          if p25 {
            p26 = 1u;
            break;
          }
          let v283 = (v230 == 5u);
          if v283 {
            p26 = 8u;
            break;
          }
          p26 = 4u;
          break;
        }
        loop {
          let v284 = (p26 == 4u);
          if v284 {
            let v285 = v279 * 4u;
            let v286 = v285 >> 2u;
            let v287 = RX[(v286 * 4u) >> 2u];
            p27 = v287;
            break;
          }
          let v288 = (p26 == 2u);
          if v288 {
            let v289 = v279 >> 1u;
            let v290 = v289 * 4u;
            let v291 = v290 >> 2u;
            let v292 = RX[(v291 * 4u) >> 2u];
            let v293 = v279 & 1u;
            let v294 = v293 * 16u;
            let v295 = v294 & 31u;
            let v296 = v292 >> v295;
            let v297 = v296 & 65535u;
            p27 = v297;
            break;
          }
          let v298 = v279 >> 2u;
          let v299 = v298 * 4u;
          let v300 = v299 >> 2u;
          let v301 = RX[(v300 * 4u) >> 2u];
          let v302 = v279 & 3u;
          let v303 = v302 * 8u;
          let v304 = v303 & 31u;
          let v305 = v301 >> v304;
          let v306 = v305 & 255u;
          p27 = v306;
          break;
        }
        loop {
          if v231 {
            loop {
              let v307 = p27 & 32768u;
              let v308 = v307 << 16u;
              let v309 = p27 >> 10u;
              let v310 = v309 & 31u;
              let v311 = p27 & 1023u;
              let v312 = (v310 == 31u);
              if v312 {
                let v313 = v308 | 2139095040u;
                let v314 = v311 << 13u;
                let v315 = v313 | v314;
                let v316 = bitcast<f32>(v315);
                p28 = v316;
                break;
              }
              let v317 = (v310 == 0u);
              if v317 {
                let v318 = (v311 == 0u);
                if v318 {
                  let v319 = bitcast<f32>(v308);
                  p28 = v319;
                  break;
                }
                let v320 = f32(v311);
                let v321 = v320 * 5.9604645E-8f;
                let v322 = bitcast<u32>(v321);
                let v323 = v322 | v308;
                let v324 = bitcast<f32>(v323);
                p28 = v324;
                break;
              }
              let v325 = v310 + 112u;
              let v326 = v325 << 23u;
              let v327 = v308 | v326;
              let v328 = v311 << 13u;
              let v329 = v327 | v328;
              let v330 = bitcast<f32>(v329);
              p28 = v330;
              break;
            }
            p29 = p28;
            break;
          }
          let v331 = (v230 == 2u);
          if v331 {
            let v332 = p27 << 16u;
            let v333 = bitcast<f32>(v332);
            p29 = v333;
            break;
          }
          let v334 = bitcast<f32>(p27);
          p29 = v334;
          break;
        }
        loop {
          let v335 = (v266 == 5u);
          if v335 {
            let v336 = bitcast<u32>(p29);
            let v337 = v336 & 2147483647u;
            let v338 = bitcast<f32>(v337);
            p31 = v338;
            break;
          }
          let v339 = (v266 == 6u);
          if v339 {
            p30 = v339;
          } else {
            let v340 = (v266 == 7u);
            p30 = v340;
          }
          if p30 {
            let v341 = p29 * p29;
            p31 = v341;
            break;
          }
          p31 = p29;
          break;
        }
        loop {
          if v267 {
            let v342 = p13 * p31;
            p36 = v342;
            break;
          }
          let v343 = (v266 == 2u);
          if v343 {
            p32 = v343;
          } else {
            let v344 = (v266 == 3u);
            p32 = v344;
          }
          if p32 {
            let v345 = bitcast<u32>(p13);
            let v346 = v345 & 2139095040u;
            let v347 = (v346 == 2139095040u);
            if v347 {
              let v348 = v345 & 8388607u;
              let v349 = (v348 != 0u);
              p33 = v349;
            } else {
              p33 = v347;
            }
            if p33 {
              p36 = p13;
              break;
            }
            let v350 = bitcast<u32>(p31);
            let v351 = v350 & 2139095040u;
            let v352 = (v351 == 2139095040u);
            if v352 {
              let v353 = v350 & 8388607u;
              let v354 = (v353 != 0u);
              p34 = v354;
            } else {
              p34 = v352;
            }
            if p34 {
              p36 = p31;
              break;
            }
            if v343 {
              let v355 = max(p13, p31);
              p35 = v355;
            } else {
              let v356 = min(p13, p31);
              p35 = v356;
            }
            p36 = p35;
            break;
          }
          let v357 = p13 + p31;
          p36 = v357;
          break;
        }
        continuing {
          let v358 = p14 + 256u;
          p13 = p36;
          p14 = v358;
        }
      }
      rsh[v85] = p13;
      workgroupBarrier();
      p15 = 128u;
      loop {
        let v359 = (p15 > 0u);
        if !(v359) {
          break;
        }
        let v360 = (v85 < p15);
        if v360 {
          let v361 = rsh[v85];
          let v362 = v85 + p15;
          let v363 = rsh[v362];
          loop {
            if v267 {
              let v364 = v361 * v363;
              p20 = v364;
              break;
            }
            let v365 = (v266 == 2u);
            if v365 {
              p16 = v365;
            } else {
              let v366 = (v266 == 3u);
              p16 = v366;
            }
            if p16 {
              let v367 = bitcast<u32>(v361);
              let v368 = v367 & 2139095040u;
              let v369 = (v368 == 2139095040u);
              if v369 {
                let v370 = v367 & 8388607u;
                let v371 = (v370 != 0u);
                p17 = v371;
              } else {
                p17 = v369;
              }
              if p17 {
                p20 = v361;
                break;
              }
              let v372 = bitcast<u32>(v363);
              let v373 = v372 & 2139095040u;
              let v374 = (v373 == 2139095040u);
              if v374 {
                let v375 = v372 & 8388607u;
                let v376 = (v375 != 0u);
                p18 = v376;
              } else {
                p18 = v374;
              }
              if p18 {
                p20 = v363;
                break;
              }
              if v365 {
                let v377 = max(v361, v363);
                p19 = v377;
              } else {
                let v378 = min(v361, v363);
                p19 = v378;
              }
              p20 = p19;
              break;
            }
            let v379 = v361 + v363;
            p20 = v379;
            break;
          }
          rsh[v85] = p20;
        }
        workgroupBarrier();
        continuing {
          let v380 = p15 >> 1u;
          p15 = v380;
        }
      }
      let v381 = rsh[0];
      workgroupBarrier();
      if p7 {
        loop {
          let v382 = (v266 == 1u);
          if v382 {
            let v383 = f32(v255);
            let v384 = v381 / v383;
            p37 = v384;
            break;
          }
          let v385 = (v266 == 6u);
          if v385 {
            let v386 = sqrt(v381);
            p37 = v386;
            break;
          }
          let v387 = (v266 == 8u);
          if v387 {
            let v388 = log(v381);
            p37 = v388;
            break;
          }
          p37 = v381;
          break;
        }
        loop {
          if v231 {
            loop {
              let v389 = bitcast<u32>(p37);
              let v390 = v389 >> 16u;
              let v391 = v390 & 32768u;
              let v392 = v389 & 2147483647u;
              let v393 = (v392 > 2139095040u);
              if v393 {
                let v394 = v391 | 32256u;
                p46 = v394;
                break;
              }
              let v395 = (v392 >= 1199566848u);
              if v395 {
                let v396 = v391 | 31744u;
                p46 = v396;
                break;
              }
              let v397 = (v392 < 855638017u);
              if v397 {
                p46 = v391;
                break;
              }
              let v398 = v392 >> 23u;
              let v399 = (v398 < 113u);
              if v399 {
                let v400 = v392 & 8388607u;
                let v401 = v400 | 8388608u;
                let v402 = 126u - v398;
                let v403 = v402 & 31u;
                let v404 = v401 >> v403;
                let v405 = 1u << v403;
                let v406 = v405 - 1u;
                let v407 = v401 & v406;
                let v408 = v402 - 1u;
                let v409 = v408 & 31u;
                let v410 = 1u << v409;
                let v411 = (v407 > v410);
                if v411 {
                  p44 = v411;
                } else {
                  let v412 = (v407 == v410);
                  if v412 {
                    let v413 = v404 & 1u;
                    let v414 = (v413 != 0u);
                    p43 = v414;
                  } else {
                    p43 = v412;
                  }
                  p44 = p43;
                }
                if p44 {
                  let v415 = v404 + 1u;
                  p45 = v415;
                } else {
                  p45 = v404;
                }
                let v416 = v391 | p45;
                p46 = v416;
                break;
              }
              let v417 = v392 & 8388607u;
              let v418 = v398 - 112u;
              let v419 = v418 << 10u;
              let v420 = v417 >> 13u;
              let v421 = v419 | v420;
              let v422 = v417 & 8191u;
              let v423 = (v422 > 4096u);
              if v423 {
                p41 = v423;
              } else {
                let v424 = (v422 == 4096u);
                if v424 {
                  let v425 = v421 & 1u;
                  let v426 = (v425 != 0u);
                  p40 = v426;
                } else {
                  p40 = v424;
                }
                p41 = p40;
              }
              if p41 {
                let v427 = v421 + 1u;
                p42 = v427;
              } else {
                p42 = v421;
              }
              let v428 = v391 | p42;
              p46 = v428;
              break;
            }
            p47 = p46;
            break;
          }
          let v429 = (v230 == 2u);
          if v429 {
            loop {
              let v430 = bitcast<u32>(p37);
              let v431 = v430 & 2139095040u;
              let v432 = (v431 == 2139095040u);
              if v432 {
                let v433 = v430 & 8388607u;
                let v434 = (v433 != 0u);
                p38 = v434;
              } else {
                p38 = v432;
              }
              if p38 {
                let v435 = v430 >> 16u;
                let v436 = v435 | 64u;
                let v437 = v436 & 65535u;
                p39 = v437;
                break;
              }
              let v438 = v430 + 32767u;
              let v439 = v430 >> 16u;
              let v440 = v439 & 1u;
              let v441 = v438 + v440;
              let v442 = v441 >> 16u;
              p39 = v442;
              break;
            }
            p47 = p39;
            break;
          }
          let v443 = bitcast<u32>(p37);
          p47 = v443;
          break;
        }
        if v240 {
          let v444 = p3 * 8u;
          let v445 = p6 * v444;
          let v446 = (p3 == 2u);
          if v446 {
            p48 = 65535u;
          } else {
            p48 = 255u;
          }
          let v447 = v445 & 31u;
          let v448 = p48 << v447;
          let v449 = ~v448;
          let v450 = p5 & v449;
          let v451 = p47 << v447;
          let v452 = v451 & v448;
          let v453 = v450 | v452;
          p49 = v453;
        } else {
          p49 = p47;
        }
        p50 = p49;
      } else {
        p50 = p5;
      }
      continuing {
        let v454 = p6 + 1u;
        p5 = p50;
        p6 = v454;
      }
    }
    let v455 = (v85 == 0u);
    if v455 {
      let v456 = v239 * 4u;
      let v457 = v456 >> 2u;
      RO[(v457 * 4u) >> 2u] = p5;
    }
    break;
  }
  return;
}
