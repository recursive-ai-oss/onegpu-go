var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7f800000: u32 = 0x7f800000u;
var<private> kErfInv: array<f32, 80>;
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
  var v109: bool;
  var v124: bool;
  var v234: bool;
  var v272: bool;
  let v78 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v78;
  let v79 = a_RdPartial_gid;
  let v80 = a_RdPartial_tid;
  loop {
    let v81 = v79[1];
    let v82 = rp[2][1];
    let v83 = v81 * v82;
    let v84 = v79[0];
    let v85 = v83 + v84;
    let v86 = v80[0];
    let v87 = rp[1][2];
    let v88 = (v87 > 1u);
    if v88 {
      let v89 = v85 / v87;
      let v90 = v85 % v87;
      let v91 = rp[1][0];
      let v92 = (v89 >= v91);
      if v92 {
        break;
      }
      let v93 = rp[1][3];
      let v94 = v90 * v93;
      let v95 = rp[1][1];
      let v96 = v94 + v93;
      let v97 = min(v95, v96);
      let v98 = rp[0][2];
      p51 = v89;
      p52 = 0u;
      p53 = 3i;
      loop {
        let v99 = (p53 >= 0i);
        if !(v99) {
          break;
        }
        let v100 = rp[((u32(p53)) * 4u + 48u) >> 4u][(((u32(p53)) * 4u + 48u) >> 2u) & 3u];
        let v101 = p51 % v100;
        let v102 = rp[((u32(p53)) * 4u + 64u) >> 4u][(((u32(p53)) * 4u + 64u) >> 2u) & 3u];
        let v103 = v101 * v102;
        let v104 = p52 + v103;
        let v105 = p51 / v100;
        continuing {
          let v106 = p53 - 1i;
          p51 = v105;
          p52 = v104;
          p53 = v106;
        }
      }
      let v107 = v98 + p52;
      let v108 = rp[0][0];
      loop {
        v109 = (v108 == 4u);
        if v109 {
          p54 = 1.0f;
          break;
        }
        let v110 = (v108 == 2u);
        if v110 {
          p54 = bitcast<f32>(const_bits_ff800000);
          break;
        }
        let v111 = (v108 == 3u);
        if v111 {
          p54 = bitcast<f32>(const_bits_7f800000);
          break;
        }
        p54 = 0.0f;
        break;
      }
      let v112 = v94 + v86;
      p55 = p54;
      p56 = v112;
      loop {
        let v113 = (p56 < v97);
        if !(v113) {
          break;
        }
        let v114 = rp[0][1];
        p63 = p56;
        p64 = 0u;
        p65 = 3i;
        loop {
          let v115 = (p65 >= 0i);
          if !(v115) {
            break;
          }
          let v116 = rp[((u32(p65)) * 4u + 80u) >> 4u][(((u32(p65)) * 4u + 80u) >> 2u) & 3u];
          let v117 = p63 % v116;
          let v118 = rp[((u32(p65)) * 4u + 96u) >> 4u][(((u32(p65)) * 4u + 96u) >> 2u) & 3u];
          let v119 = v117 * v118;
          let v120 = p64 + v119;
          let v121 = p63 / v116;
          continuing {
            let v122 = p65 - 1i;
            p63 = v121;
            p64 = v120;
            p65 = v122;
          }
        }
        let v123 = v107 + p64;
        loop {
          v124 = (v114 == 1u);
          if v124 {
            p66 = v124;
          } else {
            let v125 = (v114 == 2u);
            p66 = v125;
          }
          if p66 {
            p68 = 2u;
            break;
          }
          let v126 = (v114 == 6u);
          if v126 {
            p67 = v126;
          } else {
            let v127 = (v114 == 7u);
            p67 = v127;
          }
          if p67 {
            p68 = 1u;
            break;
          }
          let v128 = (v114 == 5u);
          if v128 {
            p68 = 8u;
            break;
          }
          p68 = 4u;
          break;
        }
        loop {
          let v129 = (p68 == 4u);
          if v129 {
            let v130 = v123 * 4u;
            let v131 = v130 >> 2u;
            let v132 = RX[(v131 * 4u) >> 2u];
            p69 = v132;
            break;
          }
          let v133 = (p68 == 2u);
          if v133 {
            let v134 = v123 >> 1u;
            let v135 = v134 * 4u;
            let v136 = v135 >> 2u;
            let v137 = RX[(v136 * 4u) >> 2u];
            let v138 = v123 & 1u;
            let v139 = v138 * 16u;
            let v140 = v139 & 31u;
            let v141 = v137 >> v140;
            let v142 = v141 & 65535u;
            p69 = v142;
            break;
          }
          let v143 = v123 >> 2u;
          let v144 = v143 * 4u;
          let v145 = v144 >> 2u;
          let v146 = RX[(v145 * 4u) >> 2u];
          let v147 = v123 & 3u;
          let v148 = v147 * 8u;
          let v149 = v148 & 31u;
          let v150 = v146 >> v149;
          let v151 = v150 & 255u;
          p69 = v151;
          break;
        }
        loop {
          if v124 {
            loop {
              let v152 = p69 & 32768u;
              let v153 = v152 << 16u;
              let v154 = p69 >> 10u;
              let v155 = v154 & 31u;
              let v156 = p69 & 1023u;
              let v157 = (v155 == 31u);
              if v157 {
                let v158 = v153 | 2139095040u;
                let v159 = v156 << 13u;
                let v160 = v158 | v159;
                let v161 = bitcast<f32>(v160);
                p70 = v161;
                break;
              }
              let v162 = (v155 == 0u);
              if v162 {
                let v163 = (v156 == 0u);
                if v163 {
                  let v164 = bitcast<f32>(v153);
                  p70 = v164;
                  break;
                }
                let v165 = f32(v156);
                let v166 = v165 * 5.9604645E-8f;
                let v167 = bitcast<u32>(v166);
                let v168 = v167 | v153;
                let v169 = bitcast<f32>(v168);
                p70 = v169;
                break;
              }
              let v170 = v155 + 112u;
              let v171 = v170 << 23u;
              let v172 = v153 | v171;
              let v173 = v156 << 13u;
              let v174 = v172 | v173;
              let v175 = bitcast<f32>(v174);
              p70 = v175;
              break;
            }
            p71 = p70;
            break;
          }
          let v176 = (v114 == 2u);
          if v176 {
            let v177 = p69 << 16u;
            let v178 = bitcast<f32>(v177);
            p71 = v178;
            break;
          }
          let v179 = bitcast<f32>(p69);
          p71 = v179;
          break;
        }
        loop {
          let v180 = (v108 == 5u);
          if v180 {
            let v181 = bitcast<u32>(p71);
            let v182 = v181 & 2147483647u;
            let v183 = bitcast<f32>(v182);
            p73 = v183;
            break;
          }
          let v184 = (v108 == 6u);
          if v184 {
            p72 = v184;
          } else {
            let v185 = (v108 == 7u);
            p72 = v185;
          }
          if p72 {
            let v186 = p71 * p71;
            p73 = v186;
            break;
          }
          p73 = p71;
          break;
        }
        loop {
          if v109 {
            let v187 = p55 * p73;
            p78 = v187;
            break;
          }
          let v188 = (v108 == 2u);
          if v188 {
            p74 = v188;
          } else {
            let v189 = (v108 == 3u);
            p74 = v189;
          }
          if p74 {
            let v190 = bitcast<u32>(p55);
            let v191 = v190 & 2139095040u;
            let v192 = (v191 == 2139095040u);
            if v192 {
              let v193 = v190 & 8388607u;
              let v194 = (v193 != 0u);
              p75 = v194;
            } else {
              p75 = v192;
            }
            if p75 {
              p78 = p55;
              break;
            }
            let v195 = bitcast<u32>(p73);
            let v196 = v195 & 2139095040u;
            let v197 = (v196 == 2139095040u);
            if v197 {
              let v198 = v195 & 8388607u;
              let v199 = (v198 != 0u);
              p76 = v199;
            } else {
              p76 = v197;
            }
            if p76 {
              p78 = p73;
              break;
            }
            if v188 {
              let v200 = max(p55, p73);
              p77 = v200;
            } else {
              let v201 = min(p55, p73);
              p77 = v201;
            }
            p78 = p77;
            break;
          }
          let v202 = p55 + p73;
          p78 = v202;
          break;
        }
        continuing {
          let v203 = p56 + 256u;
          p55 = p78;
          p56 = v203;
        }
      }
      rsh[v86] = p55;
      workgroupBarrier();
      p57 = 128u;
      loop {
        let v204 = (p57 > 0u);
        if !(v204) {
          break;
        }
        let v205 = (v86 < p57);
        if v205 {
          let v206 = rsh[v86];
          let v207 = v86 + p57;
          let v208 = rsh[v207];
          loop {
            if v109 {
              let v209 = v206 * v208;
              p62 = v209;
              break;
            }
            let v210 = (v108 == 2u);
            if v210 {
              p58 = v210;
            } else {
              let v211 = (v108 == 3u);
              p58 = v211;
            }
            if p58 {
              let v212 = bitcast<u32>(v206);
              let v213 = v212 & 2139095040u;
              let v214 = (v213 == 2139095040u);
              if v214 {
                let v215 = v212 & 8388607u;
                let v216 = (v215 != 0u);
                p59 = v216;
              } else {
                p59 = v214;
              }
              if p59 {
                p62 = v206;
                break;
              }
              let v217 = bitcast<u32>(v208);
              let v218 = v217 & 2139095040u;
              let v219 = (v218 == 2139095040u);
              if v219 {
                let v220 = v217 & 8388607u;
                let v221 = (v220 != 0u);
                p60 = v221;
              } else {
                p60 = v219;
              }
              if p60 {
                p62 = v208;
                break;
              }
              if v210 {
                let v222 = max(v206, v208);
                p61 = v222;
              } else {
                let v223 = min(v206, v208);
                p61 = v223;
              }
              p62 = p61;
              break;
            }
            let v224 = v206 + v208;
            p62 = v224;
            break;
          }
          rsh[v86] = p62;
        }
        workgroupBarrier();
        continuing {
          let v225 = p57 >> 1u;
          p57 = v225;
        }
      }
      let v226 = rsh[0];
      workgroupBarrier();
      let v227 = (v86 == 0u);
      if v227 {
        let v228 = rp[2][0];
        let v229 = v228 + v85;
        let v230 = v229 * 4u;
        let v231 = v230 >> 2u;
        let v232 = bitcast<u32>(v226);
        RP[(v231 * 4u) >> 2u] = v232;
      }
      break;
    }
    let v233 = rp[0][1];
    loop {
      v234 = (v233 == 1u);
      if v234 {
        p1 = v234;
      } else {
        let v235 = (v233 == 2u);
        p1 = v235;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v236 = (v233 == 6u);
      if v236 {
        p2 = v236;
      } else {
        let v237 = (v233 == 7u);
        p2 = v237;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v238 = (v233 == 5u);
      if v238 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v239 = 4u / p3;
    let v240 = rp[0][3];
    let v241 = v240 / v239;
    let v242 = v85 + v241;
    let v243 = v242 * v239;
    let v244 = rp[1][0];
    let v245 = v240 + v244;
    let v246 = (v243 >= v245);
    if v246 {
      break;
    }
    let v247 = (v239 > 1u);
    if v247 {
      let v248 = v242 * 4u;
      let v249 = v248 >> 2u;
      let v250 = RO[(v249 * 4u) >> 2u];
      p4 = v250;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v251 = (p6 < v239);
      if !(v251) {
        break;
      }
      let v252 = v243 + p6;
      let v253 = i32(v252);
      let v254 = i32(v240);
      let v255 = v253 - v254;
      let v256 = (v255 >= 0i);
      if v256 {
        let v257 = i32(v244);
        let v258 = (v255 < v257);
        p7 = v258;
      } else {
        p7 = v256;
      }
      if p7 {
        let v259 = u32(v255);
        p8 = v259;
      } else {
        p8 = 0u;
      }
      let v260 = rp[1][1];
      let v261 = rp[0][2];
      p9 = p8;
      p10 = 0u;
      p11 = 3i;
      loop {
        let v262 = (p11 >= 0i);
        if !(v262) {
          break;
        }
        let v263 = rp[((u32(p11)) * 4u + 48u) >> 4u][(((u32(p11)) * 4u + 48u) >> 2u) & 3u];
        let v264 = p9 % v263;
        let v265 = rp[((u32(p11)) * 4u + 64u) >> 4u][(((u32(p11)) * 4u + 64u) >> 2u) & 3u];
        let v266 = v264 * v265;
        let v267 = p10 + v266;
        let v268 = p9 / v263;
        continuing {
          let v269 = p11 - 1i;
          p9 = v268;
          p10 = v267;
          p11 = v269;
        }
      }
      let v270 = v261 + p10;
      let v271 = rp[0][0];
      loop {
        v272 = (v271 == 4u);
        if v272 {
          p12 = 1.0f;
          break;
        }
        let v273 = (v271 == 2u);
        if v273 {
          p12 = bitcast<f32>(const_bits_ff800000);
          break;
        }
        let v274 = (v271 == 3u);
        if v274 {
          p12 = bitcast<f32>(const_bits_7f800000);
          break;
        }
        p12 = 0.0f;
        break;
      }
      p13 = p12;
      p14 = v86;
      loop {
        let v275 = (p14 < v260);
        if !(v275) {
          break;
        }
        p21 = p14;
        p22 = 0u;
        p23 = 3i;
        loop {
          let v276 = (p23 >= 0i);
          if !(v276) {
            break;
          }
          let v277 = rp[((u32(p23)) * 4u + 80u) >> 4u][(((u32(p23)) * 4u + 80u) >> 2u) & 3u];
          let v278 = p21 % v277;
          let v279 = rp[((u32(p23)) * 4u + 96u) >> 4u][(((u32(p23)) * 4u + 96u) >> 2u) & 3u];
          let v280 = v278 * v279;
          let v281 = p22 + v280;
          let v282 = p21 / v277;
          continuing {
            let v283 = p23 - 1i;
            p21 = v282;
            p22 = v281;
            p23 = v283;
          }
        }
        let v284 = v270 + p22;
        loop {
          if v234 {
            p24 = v234;
          } else {
            let v285 = (v233 == 2u);
            p24 = v285;
          }
          if p24 {
            p26 = 2u;
            break;
          }
          let v286 = (v233 == 6u);
          if v286 {
            p25 = v286;
          } else {
            let v287 = (v233 == 7u);
            p25 = v287;
          }
          if p25 {
            p26 = 1u;
            break;
          }
          let v288 = (v233 == 5u);
          if v288 {
            p26 = 8u;
            break;
          }
          p26 = 4u;
          break;
        }
        loop {
          let v289 = (p26 == 4u);
          if v289 {
            let v290 = v284 * 4u;
            let v291 = v290 >> 2u;
            let v292 = RX[(v291 * 4u) >> 2u];
            p27 = v292;
            break;
          }
          let v293 = (p26 == 2u);
          if v293 {
            let v294 = v284 >> 1u;
            let v295 = v294 * 4u;
            let v296 = v295 >> 2u;
            let v297 = RX[(v296 * 4u) >> 2u];
            let v298 = v284 & 1u;
            let v299 = v298 * 16u;
            let v300 = v299 & 31u;
            let v301 = v297 >> v300;
            let v302 = v301 & 65535u;
            p27 = v302;
            break;
          }
          let v303 = v284 >> 2u;
          let v304 = v303 * 4u;
          let v305 = v304 >> 2u;
          let v306 = RX[(v305 * 4u) >> 2u];
          let v307 = v284 & 3u;
          let v308 = v307 * 8u;
          let v309 = v308 & 31u;
          let v310 = v306 >> v309;
          let v311 = v310 & 255u;
          p27 = v311;
          break;
        }
        loop {
          if v234 {
            loop {
              let v312 = p27 & 32768u;
              let v313 = v312 << 16u;
              let v314 = p27 >> 10u;
              let v315 = v314 & 31u;
              let v316 = p27 & 1023u;
              let v317 = (v315 == 31u);
              if v317 {
                let v318 = v313 | 2139095040u;
                let v319 = v316 << 13u;
                let v320 = v318 | v319;
                let v321 = bitcast<f32>(v320);
                p28 = v321;
                break;
              }
              let v322 = (v315 == 0u);
              if v322 {
                let v323 = (v316 == 0u);
                if v323 {
                  let v324 = bitcast<f32>(v313);
                  p28 = v324;
                  break;
                }
                let v325 = f32(v316);
                let v326 = v325 * 5.9604645E-8f;
                let v327 = bitcast<u32>(v326);
                let v328 = v327 | v313;
                let v329 = bitcast<f32>(v328);
                p28 = v329;
                break;
              }
              let v330 = v315 + 112u;
              let v331 = v330 << 23u;
              let v332 = v313 | v331;
              let v333 = v316 << 13u;
              let v334 = v332 | v333;
              let v335 = bitcast<f32>(v334);
              p28 = v335;
              break;
            }
            p29 = p28;
            break;
          }
          let v336 = (v233 == 2u);
          if v336 {
            let v337 = p27 << 16u;
            let v338 = bitcast<f32>(v337);
            p29 = v338;
            break;
          }
          let v339 = bitcast<f32>(p27);
          p29 = v339;
          break;
        }
        loop {
          let v340 = (v271 == 5u);
          if v340 {
            let v341 = bitcast<u32>(p29);
            let v342 = v341 & 2147483647u;
            let v343 = bitcast<f32>(v342);
            p31 = v343;
            break;
          }
          let v344 = (v271 == 6u);
          if v344 {
            p30 = v344;
          } else {
            let v345 = (v271 == 7u);
            p30 = v345;
          }
          if p30 {
            let v346 = p29 * p29;
            p31 = v346;
            break;
          }
          p31 = p29;
          break;
        }
        loop {
          if v272 {
            let v347 = p13 * p31;
            p36 = v347;
            break;
          }
          let v348 = (v271 == 2u);
          if v348 {
            p32 = v348;
          } else {
            let v349 = (v271 == 3u);
            p32 = v349;
          }
          if p32 {
            let v350 = bitcast<u32>(p13);
            let v351 = v350 & 2139095040u;
            let v352 = (v351 == 2139095040u);
            if v352 {
              let v353 = v350 & 8388607u;
              let v354 = (v353 != 0u);
              p33 = v354;
            } else {
              p33 = v352;
            }
            if p33 {
              p36 = p13;
              break;
            }
            let v355 = bitcast<u32>(p31);
            let v356 = v355 & 2139095040u;
            let v357 = (v356 == 2139095040u);
            if v357 {
              let v358 = v355 & 8388607u;
              let v359 = (v358 != 0u);
              p34 = v359;
            } else {
              p34 = v357;
            }
            if p34 {
              p36 = p31;
              break;
            }
            if v348 {
              let v360 = max(p13, p31);
              p35 = v360;
            } else {
              let v361 = min(p13, p31);
              p35 = v361;
            }
            p36 = p35;
            break;
          }
          let v362 = p13 + p31;
          p36 = v362;
          break;
        }
        continuing {
          let v363 = p14 + 256u;
          p13 = p36;
          p14 = v363;
        }
      }
      rsh[v86] = p13;
      workgroupBarrier();
      p15 = 128u;
      loop {
        let v364 = (p15 > 0u);
        if !(v364) {
          break;
        }
        let v365 = (v86 < p15);
        if v365 {
          let v366 = rsh[v86];
          let v367 = v86 + p15;
          let v368 = rsh[v367];
          loop {
            if v272 {
              let v369 = v366 * v368;
              p20 = v369;
              break;
            }
            let v370 = (v271 == 2u);
            if v370 {
              p16 = v370;
            } else {
              let v371 = (v271 == 3u);
              p16 = v371;
            }
            if p16 {
              let v372 = bitcast<u32>(v366);
              let v373 = v372 & 2139095040u;
              let v374 = (v373 == 2139095040u);
              if v374 {
                let v375 = v372 & 8388607u;
                let v376 = (v375 != 0u);
                p17 = v376;
              } else {
                p17 = v374;
              }
              if p17 {
                p20 = v366;
                break;
              }
              let v377 = bitcast<u32>(v368);
              let v378 = v377 & 2139095040u;
              let v379 = (v378 == 2139095040u);
              if v379 {
                let v380 = v377 & 8388607u;
                let v381 = (v380 != 0u);
                p18 = v381;
              } else {
                p18 = v379;
              }
              if p18 {
                p20 = v368;
                break;
              }
              if v370 {
                let v382 = max(v366, v368);
                p19 = v382;
              } else {
                let v383 = min(v366, v368);
                p19 = v383;
              }
              p20 = p19;
              break;
            }
            let v384 = v366 + v368;
            p20 = v384;
            break;
          }
          rsh[v86] = p20;
        }
        workgroupBarrier();
        continuing {
          let v385 = p15 >> 1u;
          p15 = v385;
        }
      }
      let v386 = rsh[0];
      workgroupBarrier();
      if p7 {
        loop {
          let v387 = (v271 == 1u);
          if v387 {
            let v388 = f32(v260);
            let v389 = v386 / v388;
            p37 = v389;
            break;
          }
          let v390 = (v271 == 6u);
          if v390 {
            let v391 = sqrt(v386);
            p37 = v391;
            break;
          }
          let v392 = (v271 == 8u);
          if v392 {
            let v393 = log(v386);
            p37 = v393;
            break;
          }
          p37 = v386;
          break;
        }
        loop {
          if v234 {
            loop {
              let v394 = bitcast<u32>(p37);
              let v395 = v394 >> 16u;
              let v396 = v395 & 32768u;
              let v397 = v394 & 2147483647u;
              let v398 = (v397 > 2139095040u);
              if v398 {
                let v399 = v396 | 32256u;
                p46 = v399;
                break;
              }
              let v400 = (v397 >= 1199566848u);
              if v400 {
                let v401 = v396 | 31744u;
                p46 = v401;
                break;
              }
              let v402 = (v397 < 855638017u);
              if v402 {
                p46 = v396;
                break;
              }
              let v403 = v397 >> 23u;
              let v404 = (v403 < 113u);
              if v404 {
                let v405 = v397 & 8388607u;
                let v406 = v405 | 8388608u;
                let v407 = 126u - v403;
                let v408 = v407 & 31u;
                let v409 = v406 >> v408;
                let v410 = 1u << v408;
                let v411 = v410 - 1u;
                let v412 = v406 & v411;
                let v413 = v407 - 1u;
                let v414 = v413 & 31u;
                let v415 = 1u << v414;
                let v416 = (v412 > v415);
                if v416 {
                  p44 = v416;
                } else {
                  let v417 = (v412 == v415);
                  if v417 {
                    let v418 = v409 & 1u;
                    let v419 = (v418 != 0u);
                    p43 = v419;
                  } else {
                    p43 = v417;
                  }
                  p44 = p43;
                }
                if p44 {
                  let v420 = v409 + 1u;
                  p45 = v420;
                } else {
                  p45 = v409;
                }
                let v421 = v396 | p45;
                p46 = v421;
                break;
              }
              let v422 = v397 & 8388607u;
              let v423 = v403 - 112u;
              let v424 = v423 << 10u;
              let v425 = v422 >> 13u;
              let v426 = v424 | v425;
              let v427 = v422 & 8191u;
              let v428 = (v427 > 4096u);
              if v428 {
                p41 = v428;
              } else {
                let v429 = (v427 == 4096u);
                if v429 {
                  let v430 = v426 & 1u;
                  let v431 = (v430 != 0u);
                  p40 = v431;
                } else {
                  p40 = v429;
                }
                p41 = p40;
              }
              if p41 {
                let v432 = v426 + 1u;
                p42 = v432;
              } else {
                p42 = v426;
              }
              let v433 = v396 | p42;
              p46 = v433;
              break;
            }
            p47 = p46;
            break;
          }
          let v434 = (v233 == 2u);
          if v434 {
            loop {
              let v435 = bitcast<u32>(p37);
              let v436 = v435 & 2139095040u;
              let v437 = (v436 == 2139095040u);
              if v437 {
                let v438 = v435 & 8388607u;
                let v439 = (v438 != 0u);
                p38 = v439;
              } else {
                p38 = v437;
              }
              if p38 {
                let v440 = v435 >> 16u;
                let v441 = v440 | 64u;
                let v442 = v441 & 65535u;
                p39 = v442;
                break;
              }
              let v443 = v435 + 32767u;
              let v444 = v435 >> 16u;
              let v445 = v444 & 1u;
              let v446 = v443 + v445;
              let v447 = v446 >> 16u;
              p39 = v447;
              break;
            }
            p47 = p39;
            break;
          }
          let v448 = bitcast<u32>(p37);
          p47 = v448;
          break;
        }
        if v247 {
          let v449 = p3 * 8u;
          let v450 = p6 * v449;
          let v451 = (p3 == 2u);
          if v451 {
            p48 = 65535u;
          } else {
            p48 = 255u;
          }
          let v452 = v450 & 31u;
          let v453 = p48 << v452;
          let v454 = ~v453;
          let v455 = p5 & v454;
          let v456 = p47 << v452;
          let v457 = v456 & v453;
          let v458 = v455 | v457;
          p49 = v458;
        } else {
          p49 = p47;
        }
        p50 = p49;
      } else {
        p50 = p5;
      }
      continuing {
        let v459 = p6 + 1u;
        p5 = p50;
        p6 = v459;
      }
    }
    let v460 = (v86 == 0u);
    if v460 {
      let v461 = v242 * 4u;
      let v462 = v461 >> 2u;
      RO[(v462 * 4u) >> 2u] = p5;
    }
    break;
  }
  return;
}
