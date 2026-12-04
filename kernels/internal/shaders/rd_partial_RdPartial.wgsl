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
  var v108: bool;
  var v123: bool;
  var v233: bool;
  var v271: bool;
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
      let v90 = rp[1][0];
      let v91 = (v88 >= v90);
      if v91 {
        break;
      }
      let v92 = rp[1][3];
      let v93 = v89 * v92;
      let v94 = rp[1][1];
      let v95 = v93 + v92;
      let v96 = min(v94, v95);
      let v97 = rp[0][2];
      p51 = v88;
      p52 = 0u;
      p53 = 3i;
      loop {
        let v98 = (p53 >= 0i);
        if !(v98) {
          break;
        }
        let v99 = rp[((u32(p53)) * 4u + 48u) >> 4u][(((u32(p53)) * 4u + 48u) >> 2u) & 3u];
        let v100 = p51 % v99;
        let v101 = rp[((u32(p53)) * 4u + 64u) >> 4u][(((u32(p53)) * 4u + 64u) >> 2u) & 3u];
        let v102 = v100 * v101;
        let v103 = p52 + v102;
        let v104 = p51 / v99;
        continuing {
          let v105 = p53 - 1i;
          p51 = v104;
          p52 = v103;
          p53 = v105;
        }
      }
      let v106 = v97 + p52;
      let v107 = rp[0][0];
      loop {
        v108 = (v107 == 4u);
        if v108 {
          p54 = 1.0f;
          break;
        }
        let v109 = (v107 == 2u);
        if v109 {
          p54 = bitcast<f32>(const_bits_ff800000);
          break;
        }
        let v110 = (v107 == 3u);
        if v110 {
          p54 = bitcast<f32>(const_bits_7f800000);
          break;
        }
        p54 = 0.0f;
        break;
      }
      let v111 = v93 + v85;
      p55 = p54;
      p56 = v111;
      loop {
        let v112 = (p56 < v96);
        if !(v112) {
          break;
        }
        let v113 = rp[0][1];
        p63 = p56;
        p64 = 0u;
        p65 = 3i;
        loop {
          let v114 = (p65 >= 0i);
          if !(v114) {
            break;
          }
          let v115 = rp[((u32(p65)) * 4u + 80u) >> 4u][(((u32(p65)) * 4u + 80u) >> 2u) & 3u];
          let v116 = p63 % v115;
          let v117 = rp[((u32(p65)) * 4u + 96u) >> 4u][(((u32(p65)) * 4u + 96u) >> 2u) & 3u];
          let v118 = v116 * v117;
          let v119 = p64 + v118;
          let v120 = p63 / v115;
          continuing {
            let v121 = p65 - 1i;
            p63 = v120;
            p64 = v119;
            p65 = v121;
          }
        }
        let v122 = v106 + p64;
        loop {
          v123 = (v113 == 1u);
          if v123 {
            p66 = v123;
          } else {
            let v124 = (v113 == 2u);
            p66 = v124;
          }
          if p66 {
            p68 = 2u;
            break;
          }
          let v125 = (v113 == 6u);
          if v125 {
            p67 = v125;
          } else {
            let v126 = (v113 == 7u);
            p67 = v126;
          }
          if p67 {
            p68 = 1u;
            break;
          }
          let v127 = (v113 == 5u);
          if v127 {
            p68 = 8u;
            break;
          }
          p68 = 4u;
          break;
        }
        loop {
          let v128 = (p68 == 4u);
          if v128 {
            let v129 = v122 * 4u;
            let v130 = v129 >> 2u;
            let v131 = RX[(v130 * 4u) >> 2u];
            p69 = v131;
            break;
          }
          let v132 = (p68 == 2u);
          if v132 {
            let v133 = v122 >> 1u;
            let v134 = v133 * 4u;
            let v135 = v134 >> 2u;
            let v136 = RX[(v135 * 4u) >> 2u];
            let v137 = v122 & 1u;
            let v138 = v137 * 16u;
            let v139 = v138 & 31u;
            let v140 = v136 >> v139;
            let v141 = v140 & 65535u;
            p69 = v141;
            break;
          }
          let v142 = v122 >> 2u;
          let v143 = v142 * 4u;
          let v144 = v143 >> 2u;
          let v145 = RX[(v144 * 4u) >> 2u];
          let v146 = v122 & 3u;
          let v147 = v146 * 8u;
          let v148 = v147 & 31u;
          let v149 = v145 >> v148;
          let v150 = v149 & 255u;
          p69 = v150;
          break;
        }
        loop {
          if v123 {
            loop {
              let v151 = p69 & 32768u;
              let v152 = v151 << 16u;
              let v153 = p69 >> 10u;
              let v154 = v153 & 31u;
              let v155 = p69 & 1023u;
              let v156 = (v154 == 31u);
              if v156 {
                let v157 = v152 | 2139095040u;
                let v158 = v155 << 13u;
                let v159 = v157 | v158;
                let v160 = bitcast<f32>(v159);
                p70 = v160;
                break;
              }
              let v161 = (v154 == 0u);
              if v161 {
                let v162 = (v155 == 0u);
                if v162 {
                  let v163 = bitcast<f32>(v152);
                  p70 = v163;
                  break;
                }
                let v164 = f32(v155);
                let v165 = v164 * 5.9604645E-8f;
                let v166 = bitcast<u32>(v165);
                let v167 = v166 | v152;
                let v168 = bitcast<f32>(v167);
                p70 = v168;
                break;
              }
              let v169 = v154 + 112u;
              let v170 = v169 << 23u;
              let v171 = v152 | v170;
              let v172 = v155 << 13u;
              let v173 = v171 | v172;
              let v174 = bitcast<f32>(v173);
              p70 = v174;
              break;
            }
            p71 = p70;
            break;
          }
          let v175 = (v113 == 2u);
          if v175 {
            let v176 = p69 << 16u;
            let v177 = bitcast<f32>(v176);
            p71 = v177;
            break;
          }
          let v178 = bitcast<f32>(p69);
          p71 = v178;
          break;
        }
        loop {
          let v179 = (v107 == 5u);
          if v179 {
            let v180 = bitcast<u32>(p71);
            let v181 = v180 & 2147483647u;
            let v182 = bitcast<f32>(v181);
            p73 = v182;
            break;
          }
          let v183 = (v107 == 6u);
          if v183 {
            p72 = v183;
          } else {
            let v184 = (v107 == 7u);
            p72 = v184;
          }
          if p72 {
            let v185 = p71 * p71;
            p73 = v185;
            break;
          }
          p73 = p71;
          break;
        }
        loop {
          if v108 {
            let v186 = p55 * p73;
            p78 = v186;
            break;
          }
          let v187 = (v107 == 2u);
          if v187 {
            p74 = v187;
          } else {
            let v188 = (v107 == 3u);
            p74 = v188;
          }
          if p74 {
            let v189 = bitcast<u32>(p55);
            let v190 = v189 & 2139095040u;
            let v191 = (v190 == 2139095040u);
            if v191 {
              let v192 = v189 & 8388607u;
              let v193 = (v192 != 0u);
              p75 = v193;
            } else {
              p75 = v191;
            }
            if p75 {
              p78 = p55;
              break;
            }
            let v194 = bitcast<u32>(p73);
            let v195 = v194 & 2139095040u;
            let v196 = (v195 == 2139095040u);
            if v196 {
              let v197 = v194 & 8388607u;
              let v198 = (v197 != 0u);
              p76 = v198;
            } else {
              p76 = v196;
            }
            if p76 {
              p78 = p73;
              break;
            }
            if v187 {
              let v199 = max(p55, p73);
              p77 = v199;
            } else {
              let v200 = min(p55, p73);
              p77 = v200;
            }
            p78 = p77;
            break;
          }
          let v201 = p55 + p73;
          p78 = v201;
          break;
        }
        continuing {
          let v202 = p56 + 256u;
          p55 = p78;
          p56 = v202;
        }
      }
      rsh[v85] = p55;
      workgroupBarrier();
      p57 = 128u;
      loop {
        let v203 = (p57 > 0u);
        if !(v203) {
          break;
        }
        let v204 = (v85 < p57);
        if v204 {
          let v205 = rsh[v85];
          let v206 = v85 + p57;
          let v207 = rsh[v206];
          loop {
            if v108 {
              let v208 = v205 * v207;
              p62 = v208;
              break;
            }
            let v209 = (v107 == 2u);
            if v209 {
              p58 = v209;
            } else {
              let v210 = (v107 == 3u);
              p58 = v210;
            }
            if p58 {
              let v211 = bitcast<u32>(v205);
              let v212 = v211 & 2139095040u;
              let v213 = (v212 == 2139095040u);
              if v213 {
                let v214 = v211 & 8388607u;
                let v215 = (v214 != 0u);
                p59 = v215;
              } else {
                p59 = v213;
              }
              if p59 {
                p62 = v205;
                break;
              }
              let v216 = bitcast<u32>(v207);
              let v217 = v216 & 2139095040u;
              let v218 = (v217 == 2139095040u);
              if v218 {
                let v219 = v216 & 8388607u;
                let v220 = (v219 != 0u);
                p60 = v220;
              } else {
                p60 = v218;
              }
              if p60 {
                p62 = v207;
                break;
              }
              if v209 {
                let v221 = max(v205, v207);
                p61 = v221;
              } else {
                let v222 = min(v205, v207);
                p61 = v222;
              }
              p62 = p61;
              break;
            }
            let v223 = v205 + v207;
            p62 = v223;
            break;
          }
          rsh[v85] = p62;
        }
        workgroupBarrier();
        continuing {
          let v224 = p57 >> 1u;
          p57 = v224;
        }
      }
      let v225 = rsh[0];
      workgroupBarrier();
      let v226 = (v85 == 0u);
      if v226 {
        let v227 = rp[2][0];
        let v228 = v227 + v84;
        let v229 = v228 * 4u;
        let v230 = v229 >> 2u;
        let v231 = bitcast<u32>(v225);
        RP[(v230 * 4u) >> 2u] = v231;
      }
      break;
    }
    let v232 = rp[0][1];
    loop {
      v233 = (v232 == 1u);
      if v233 {
        p1 = v233;
      } else {
        let v234 = (v232 == 2u);
        p1 = v234;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v235 = (v232 == 6u);
      if v235 {
        p2 = v235;
      } else {
        let v236 = (v232 == 7u);
        p2 = v236;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v237 = (v232 == 5u);
      if v237 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v238 = 4u / p3;
    let v239 = rp[0][3];
    let v240 = v239 / v238;
    let v241 = v84 + v240;
    let v242 = v241 * v238;
    let v243 = rp[1][0];
    let v244 = v239 + v243;
    let v245 = (v242 >= v244);
    if v245 {
      break;
    }
    let v246 = (v238 > 1u);
    if v246 {
      let v247 = v241 * 4u;
      let v248 = v247 >> 2u;
      let v249 = RO[(v248 * 4u) >> 2u];
      p4 = v249;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v250 = (p6 < v238);
      if !(v250) {
        break;
      }
      let v251 = v242 + p6;
      let v252 = i32(v251);
      let v253 = i32(v239);
      let v254 = v252 - v253;
      let v255 = (v254 >= 0i);
      if v255 {
        let v256 = i32(v243);
        let v257 = (v254 < v256);
        p7 = v257;
      } else {
        p7 = v255;
      }
      if p7 {
        let v258 = u32(v254);
        p8 = v258;
      } else {
        p8 = 0u;
      }
      let v259 = rp[1][1];
      let v260 = rp[0][2];
      p9 = p8;
      p10 = 0u;
      p11 = 3i;
      loop {
        let v261 = (p11 >= 0i);
        if !(v261) {
          break;
        }
        let v262 = rp[((u32(p11)) * 4u + 48u) >> 4u][(((u32(p11)) * 4u + 48u) >> 2u) & 3u];
        let v263 = p9 % v262;
        let v264 = rp[((u32(p11)) * 4u + 64u) >> 4u][(((u32(p11)) * 4u + 64u) >> 2u) & 3u];
        let v265 = v263 * v264;
        let v266 = p10 + v265;
        let v267 = p9 / v262;
        continuing {
          let v268 = p11 - 1i;
          p9 = v267;
          p10 = v266;
          p11 = v268;
        }
      }
      let v269 = v260 + p10;
      let v270 = rp[0][0];
      loop {
        v271 = (v270 == 4u);
        if v271 {
          p12 = 1.0f;
          break;
        }
        let v272 = (v270 == 2u);
        if v272 {
          p12 = bitcast<f32>(const_bits_ff800000);
          break;
        }
        let v273 = (v270 == 3u);
        if v273 {
          p12 = bitcast<f32>(const_bits_7f800000);
          break;
        }
        p12 = 0.0f;
        break;
      }
      p13 = p12;
      p14 = v85;
      loop {
        let v274 = (p14 < v259);
        if !(v274) {
          break;
        }
        p21 = p14;
        p22 = 0u;
        p23 = 3i;
        loop {
          let v275 = (p23 >= 0i);
          if !(v275) {
            break;
          }
          let v276 = rp[((u32(p23)) * 4u + 80u) >> 4u][(((u32(p23)) * 4u + 80u) >> 2u) & 3u];
          let v277 = p21 % v276;
          let v278 = rp[((u32(p23)) * 4u + 96u) >> 4u][(((u32(p23)) * 4u + 96u) >> 2u) & 3u];
          let v279 = v277 * v278;
          let v280 = p22 + v279;
          let v281 = p21 / v276;
          continuing {
            let v282 = p23 - 1i;
            p21 = v281;
            p22 = v280;
            p23 = v282;
          }
        }
        let v283 = v269 + p22;
        loop {
          if v233 {
            p24 = v233;
          } else {
            let v284 = (v232 == 2u);
            p24 = v284;
          }
          if p24 {
            p26 = 2u;
            break;
          }
          let v285 = (v232 == 6u);
          if v285 {
            p25 = v285;
          } else {
            let v286 = (v232 == 7u);
            p25 = v286;
          }
          if p25 {
            p26 = 1u;
            break;
          }
          let v287 = (v232 == 5u);
          if v287 {
            p26 = 8u;
            break;
          }
          p26 = 4u;
          break;
        }
        loop {
          let v288 = (p26 == 4u);
          if v288 {
            let v289 = v283 * 4u;
            let v290 = v289 >> 2u;
            let v291 = RX[(v290 * 4u) >> 2u];
            p27 = v291;
            break;
          }
          let v292 = (p26 == 2u);
          if v292 {
            let v293 = v283 >> 1u;
            let v294 = v293 * 4u;
            let v295 = v294 >> 2u;
            let v296 = RX[(v295 * 4u) >> 2u];
            let v297 = v283 & 1u;
            let v298 = v297 * 16u;
            let v299 = v298 & 31u;
            let v300 = v296 >> v299;
            let v301 = v300 & 65535u;
            p27 = v301;
            break;
          }
          let v302 = v283 >> 2u;
          let v303 = v302 * 4u;
          let v304 = v303 >> 2u;
          let v305 = RX[(v304 * 4u) >> 2u];
          let v306 = v283 & 3u;
          let v307 = v306 * 8u;
          let v308 = v307 & 31u;
          let v309 = v305 >> v308;
          let v310 = v309 & 255u;
          p27 = v310;
          break;
        }
        loop {
          if v233 {
            loop {
              let v311 = p27 & 32768u;
              let v312 = v311 << 16u;
              let v313 = p27 >> 10u;
              let v314 = v313 & 31u;
              let v315 = p27 & 1023u;
              let v316 = (v314 == 31u);
              if v316 {
                let v317 = v312 | 2139095040u;
                let v318 = v315 << 13u;
                let v319 = v317 | v318;
                let v320 = bitcast<f32>(v319);
                p28 = v320;
                break;
              }
              let v321 = (v314 == 0u);
              if v321 {
                let v322 = (v315 == 0u);
                if v322 {
                  let v323 = bitcast<f32>(v312);
                  p28 = v323;
                  break;
                }
                let v324 = f32(v315);
                let v325 = v324 * 5.9604645E-8f;
                let v326 = bitcast<u32>(v325);
                let v327 = v326 | v312;
                let v328 = bitcast<f32>(v327);
                p28 = v328;
                break;
              }
              let v329 = v314 + 112u;
              let v330 = v329 << 23u;
              let v331 = v312 | v330;
              let v332 = v315 << 13u;
              let v333 = v331 | v332;
              let v334 = bitcast<f32>(v333);
              p28 = v334;
              break;
            }
            p29 = p28;
            break;
          }
          let v335 = (v232 == 2u);
          if v335 {
            let v336 = p27 << 16u;
            let v337 = bitcast<f32>(v336);
            p29 = v337;
            break;
          }
          let v338 = bitcast<f32>(p27);
          p29 = v338;
          break;
        }
        loop {
          let v339 = (v270 == 5u);
          if v339 {
            let v340 = bitcast<u32>(p29);
            let v341 = v340 & 2147483647u;
            let v342 = bitcast<f32>(v341);
            p31 = v342;
            break;
          }
          let v343 = (v270 == 6u);
          if v343 {
            p30 = v343;
          } else {
            let v344 = (v270 == 7u);
            p30 = v344;
          }
          if p30 {
            let v345 = p29 * p29;
            p31 = v345;
            break;
          }
          p31 = p29;
          break;
        }
        loop {
          if v271 {
            let v346 = p13 * p31;
            p36 = v346;
            break;
          }
          let v347 = (v270 == 2u);
          if v347 {
            p32 = v347;
          } else {
            let v348 = (v270 == 3u);
            p32 = v348;
          }
          if p32 {
            let v349 = bitcast<u32>(p13);
            let v350 = v349 & 2139095040u;
            let v351 = (v350 == 2139095040u);
            if v351 {
              let v352 = v349 & 8388607u;
              let v353 = (v352 != 0u);
              p33 = v353;
            } else {
              p33 = v351;
            }
            if p33 {
              p36 = p13;
              break;
            }
            let v354 = bitcast<u32>(p31);
            let v355 = v354 & 2139095040u;
            let v356 = (v355 == 2139095040u);
            if v356 {
              let v357 = v354 & 8388607u;
              let v358 = (v357 != 0u);
              p34 = v358;
            } else {
              p34 = v356;
            }
            if p34 {
              p36 = p31;
              break;
            }
            if v347 {
              let v359 = max(p13, p31);
              p35 = v359;
            } else {
              let v360 = min(p13, p31);
              p35 = v360;
            }
            p36 = p35;
            break;
          }
          let v361 = p13 + p31;
          p36 = v361;
          break;
        }
        continuing {
          let v362 = p14 + 256u;
          p13 = p36;
          p14 = v362;
        }
      }
      rsh[v85] = p13;
      workgroupBarrier();
      p15 = 128u;
      loop {
        let v363 = (p15 > 0u);
        if !(v363) {
          break;
        }
        let v364 = (v85 < p15);
        if v364 {
          let v365 = rsh[v85];
          let v366 = v85 + p15;
          let v367 = rsh[v366];
          loop {
            if v271 {
              let v368 = v365 * v367;
              p20 = v368;
              break;
            }
            let v369 = (v270 == 2u);
            if v369 {
              p16 = v369;
            } else {
              let v370 = (v270 == 3u);
              p16 = v370;
            }
            if p16 {
              let v371 = bitcast<u32>(v365);
              let v372 = v371 & 2139095040u;
              let v373 = (v372 == 2139095040u);
              if v373 {
                let v374 = v371 & 8388607u;
                let v375 = (v374 != 0u);
                p17 = v375;
              } else {
                p17 = v373;
              }
              if p17 {
                p20 = v365;
                break;
              }
              let v376 = bitcast<u32>(v367);
              let v377 = v376 & 2139095040u;
              let v378 = (v377 == 2139095040u);
              if v378 {
                let v379 = v376 & 8388607u;
                let v380 = (v379 != 0u);
                p18 = v380;
              } else {
                p18 = v378;
              }
              if p18 {
                p20 = v367;
                break;
              }
              if v369 {
                let v381 = max(v365, v367);
                p19 = v381;
              } else {
                let v382 = min(v365, v367);
                p19 = v382;
              }
              p20 = p19;
              break;
            }
            let v383 = v365 + v367;
            p20 = v383;
            break;
          }
          rsh[v85] = p20;
        }
        workgroupBarrier();
        continuing {
          let v384 = p15 >> 1u;
          p15 = v384;
        }
      }
      let v385 = rsh[0];
      workgroupBarrier();
      if p7 {
        loop {
          let v386 = (v270 == 1u);
          if v386 {
            let v387 = f32(v259);
            let v388 = v385 / v387;
            p37 = v388;
            break;
          }
          let v389 = (v270 == 6u);
          if v389 {
            let v390 = sqrt(v385);
            p37 = v390;
            break;
          }
          let v391 = (v270 == 8u);
          if v391 {
            let v392 = log(v385);
            p37 = v392;
            break;
          }
          p37 = v385;
          break;
        }
        loop {
          if v233 {
            loop {
              let v393 = bitcast<u32>(p37);
              let v394 = v393 >> 16u;
              let v395 = v394 & 32768u;
              let v396 = v393 & 2147483647u;
              let v397 = (v396 > 2139095040u);
              if v397 {
                let v398 = v395 | 32256u;
                p46 = v398;
                break;
              }
              let v399 = (v396 >= 1199566848u);
              if v399 {
                let v400 = v395 | 31744u;
                p46 = v400;
                break;
              }
              let v401 = (v396 < 855638017u);
              if v401 {
                p46 = v395;
                break;
              }
              let v402 = v396 >> 23u;
              let v403 = (v402 < 113u);
              if v403 {
                let v404 = v396 & 8388607u;
                let v405 = v404 | 8388608u;
                let v406 = 126u - v402;
                let v407 = v406 & 31u;
                let v408 = v405 >> v407;
                let v409 = 1u << v407;
                let v410 = v409 - 1u;
                let v411 = v405 & v410;
                let v412 = v406 - 1u;
                let v413 = v412 & 31u;
                let v414 = 1u << v413;
                let v415 = (v411 > v414);
                if v415 {
                  p44 = v415;
                } else {
                  let v416 = (v411 == v414);
                  if v416 {
                    let v417 = v408 & 1u;
                    let v418 = (v417 != 0u);
                    p43 = v418;
                  } else {
                    p43 = v416;
                  }
                  p44 = p43;
                }
                if p44 {
                  let v419 = v408 + 1u;
                  p45 = v419;
                } else {
                  p45 = v408;
                }
                let v420 = v395 | p45;
                p46 = v420;
                break;
              }
              let v421 = v396 & 8388607u;
              let v422 = v402 - 112u;
              let v423 = v422 << 10u;
              let v424 = v421 >> 13u;
              let v425 = v423 | v424;
              let v426 = v421 & 8191u;
              let v427 = (v426 > 4096u);
              if v427 {
                p41 = v427;
              } else {
                let v428 = (v426 == 4096u);
                if v428 {
                  let v429 = v425 & 1u;
                  let v430 = (v429 != 0u);
                  p40 = v430;
                } else {
                  p40 = v428;
                }
                p41 = p40;
              }
              if p41 {
                let v431 = v425 + 1u;
                p42 = v431;
              } else {
                p42 = v425;
              }
              let v432 = v395 | p42;
              p46 = v432;
              break;
            }
            p47 = p46;
            break;
          }
          let v433 = (v232 == 2u);
          if v433 {
            loop {
              let v434 = bitcast<u32>(p37);
              let v435 = v434 & 2139095040u;
              let v436 = (v435 == 2139095040u);
              if v436 {
                let v437 = v434 & 8388607u;
                let v438 = (v437 != 0u);
                p38 = v438;
              } else {
                p38 = v436;
              }
              if p38 {
                let v439 = v434 >> 16u;
                let v440 = v439 | 64u;
                let v441 = v440 & 65535u;
                p39 = v441;
                break;
              }
              let v442 = v434 + 32767u;
              let v443 = v434 >> 16u;
              let v444 = v443 & 1u;
              let v445 = v442 + v444;
              let v446 = v445 >> 16u;
              p39 = v446;
              break;
            }
            p47 = p39;
            break;
          }
          let v447 = bitcast<u32>(p37);
          p47 = v447;
          break;
        }
        if v246 {
          let v448 = p3 * 8u;
          let v449 = p6 * v448;
          let v450 = (p3 == 2u);
          if v450 {
            p48 = 65535u;
          } else {
            p48 = 255u;
          }
          let v451 = v449 & 31u;
          let v452 = p48 << v451;
          let v453 = ~v452;
          let v454 = p5 & v453;
          let v455 = p47 << v451;
          let v456 = v455 & v452;
          let v457 = v454 | v456;
          p49 = v457;
        } else {
          p49 = p47;
        }
        p50 = p49;
      } else {
        p50 = p5;
      }
      continuing {
        let v458 = p6 + 1u;
        p5 = p50;
        p6 = v458;
      }
    }
    let v459 = (v85 == 0u);
    if v459 {
      let v460 = v241 * 4u;
      let v461 = v460 >> 2u;
      RO[(v461 * 4u) >> 2u] = p5;
    }
    break;
  }
  return;
}
