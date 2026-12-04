var<private> kErfInv: array<f32, 80>;
@group(0) @binding(8) var<uniform> ip: array<vec4<u32>, 7>;
@group(0) @binding(0) var<storage, read_write> IA: array<u32>;
@group(0) @binding(1) var<storage, read_write> IB: array<u32>;
@group(0) @binding(2) var<storage, read_write> IC: array<u32>;
@group(0) @binding(3) var<storage, read_write> IZA: array<u32>;
@group(0) @binding(4) var<storage, read_write> IZB: array<u32>;
@group(0) @binding(5) var<storage, read_write> IBI: array<u32>;
@group(0) @binding(6) var<storage, read_write> ISC: array<u32>;
@group(0) @binding(7) var<storage, read_write> IFB: array<u32>;
var<workgroup> As: array<i32, 1024>;
var<workgroup> Bs: array<i32, 1024>;

@compute @workgroup_size(256, 1, 1)
fn I8Tile(@builtin(workgroup_id) a_I8Tile_gid: vec3<u32>, @builtin(local_invocation_id) a_I8Tile_tid: vec3<u32>) {
  var l0_acc: array<u32, 16>;
  var p2: i32;
  var p3: i32;
  var p4: i32;
  var p5: i32;
  var p6: u32;
  var p7: u32;
  var p8: u32;
  var p9: u32;
  var p10: bool;
  var p11: u32;
  var p12: u32;
  var p13: f32;
  var p14: u32;
  var p15: u32;
  var p16: bool;
  var p17: i32;
  var p18: i32;
  var p19: i32;
  var p20: i32;
  var p21: bool;
  var p22: i32;
  var p23: i32;
  var p24: u32;
  var p25: i32;
  var p26: i32;
  var v65: u32;
  var v83: u32;
  var v116: u32;
  var v135: u32;
  var v164: u32;
  var v188: u32;
  let v26 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v26;
  let v27 = a_I8Tile_gid;
  let v28 = a_I8Tile_tid;
  loop {
    let v29 = v27[1];
    let v30 = ip[6][1];
    let v31 = v29 * v30;
    let v32 = v27[0];
    let v33 = v31 + v32;
    let v34 = ip[6][2];
    let v35 = ip[6][3];
    let v36 = v34 * v35;
    let v37 = v33 / v36;
    let v38 = v33 % v36;
    let v39 = v38 / v35;
    let v40 = v38 % v35;
    let v41 = ip[1][1];
    let v42 = (v37 >= v41);
    if v42 {
      break;
    }
    let v43 = v28[0];
    let v44 = v43 % 16u;
    let v45 = v43 / 16u;
    let v46 = ip[2][1];
    let v47 = ip[3][0];
    let v48 = v37 * v47;
    let v49 = v46 + v48;
    let v50 = ip[2][2];
    let v51 = ip[3][1];
    let v52 = v37 * v51;
    let v53 = v50 + v52;
    let v54 = ip[3][2];
    let v55 = (v54 == 1u);
    if v55 {
      let v56 = ip[3][3];
      loop {
        let v57 = v56 >> 2u;
        let v58 = v57 * 4u;
        let v59 = v58 >> 2u;
        let v60 = IZA[(v59 * 4u) >> 2u];
        let v61 = v56 & 3u;
        let v62 = v61 * 8u;
        let v63 = v62 & 31u;
        let v64 = v60 >> v63;
        v65 = v64 & 255u;
        break;
      }
      let v66 = ip[0][0];
      let v67 = (v66 != 0u);
      if v67 {
        let v68 = v65 << 24u;
        let v69 = i32(v68);
        let v70 = v69 >> (u32(24i));
        p2 = v70;
      } else {
        let v71 = i32(v65);
        p2 = v71;
      }
      p3 = p2;
    } else {
      p3 = 0i;
    }
    let v72 = ip[4][0];
    let v73 = (v72 == 1u);
    if v73 {
      let v74 = ip[4][1];
      loop {
        let v75 = v74 >> 2u;
        let v76 = v75 * 4u;
        let v77 = v76 >> 2u;
        let v78 = IZB[(v77 * 4u) >> 2u];
        let v79 = v74 & 3u;
        let v80 = v79 * 8u;
        let v81 = v80 & 31u;
        let v82 = v78 >> v81;
        v83 = v82 & 255u;
        break;
      }
      let v84 = ip[0][1];
      let v85 = (v84 != 0u);
      if v85 {
        let v86 = v83 << 24u;
        let v87 = i32(v86);
        let v88 = v87 >> (u32(24i));
        p4 = v88;
      } else {
        let v89 = i32(v83);
        p4 = v89;
      }
      p5 = p4;
    } else {
      p5 = 0i;
    }
    l0_acc = array<u32, 16>();
    p6 = 0u;
    loop {
      let v90 = (p6 < 16u);
      if !(v90) {
        break;
      }
      l0_acc[p6] = 0u;
      continuing {
        let v91 = p6 + 1u;
        p6 = v91;
      }
    }
    p7 = 0u;
    loop {
      let v92 = ip[1][0];
      let v93 = (p7 < v92);
      if !(v93) {
        break;
      }
      p14 = 0u;
      loop {
        let v94 = (p14 < 4u);
        if !(v94) {
          break;
        }
        let v95 = p14 * 256u;
        let v96 = v43 + v95;
        let v97 = v96 / 16u;
        let v98 = v96 % 16u;
        let v99 = v39 * 64u;
        let v100 = v99 + v97;
        let v101 = p7 + v98;
        let v102 = ip[0][2];
        let v103 = (v100 < v102);
        if v103 {
          let v104 = (v101 < v92);
          p16 = v104;
        } else {
          p16 = v103;
        }
        if p16 {
          let v105 = (v54 == 2u);
          if v105 {
            let v106 = ip[3][3];
            let v107 = v106 + v100;
            loop {
              let v108 = v107 >> 2u;
              let v109 = v108 * 4u;
              let v110 = v109 >> 2u;
              let v111 = IZA[(v110 * 4u) >> 2u];
              let v112 = v107 & 3u;
              let v113 = v112 * 8u;
              let v114 = v113 & 31u;
              let v115 = v111 >> v114;
              v116 = v115 & 255u;
              break;
            }
            let v117 = ip[0][0];
            let v118 = (v117 != 0u);
            if v118 {
              let v119 = v116 << 24u;
              let v120 = i32(v119);
              let v121 = v120 >> (u32(24i));
              p17 = v121;
            } else {
              let v122 = i32(v116);
              p17 = v122;
            }
            p18 = p17;
          } else {
            p18 = p3;
          }
          let v123 = ip[1][3];
          let v124 = v100 * v123;
          let v125 = v49 + v124;
          let v126 = v125 + v101;
          loop {
            let v127 = v126 >> 2u;
            let v128 = v127 * 4u;
            let v129 = v128 >> 2u;
            let v130 = IA[(v129 * 4u) >> 2u];
            let v131 = v126 & 3u;
            let v132 = v131 * 8u;
            let v133 = v132 & 31u;
            let v134 = v130 >> v133;
            v135 = v134 & 255u;
            break;
          }
          let v136 = ip[0][0];
          let v137 = (v136 != 0u);
          if v137 {
            let v138 = v135 << 24u;
            let v139 = i32(v138);
            let v140 = v139 >> (u32(24i));
            p19 = v140;
          } else {
            let v141 = i32(v135);
            p19 = v141;
          }
          let v142 = p19 - p18;
          p20 = v142;
        } else {
          p20 = 0i;
        }
        let v143 = v97 * 16u;
        let v144 = v143 + v98;
        As[v144] = p20;
        let v145 = v96 / 64u;
        let v146 = v96 % 64u;
        let v147 = p7 + v145;
        let v148 = v40 * 64u;
        let v149 = v148 + v146;
        let v150 = (v147 < v92);
        if v150 {
          let v151 = ip[0][3];
          let v152 = (v149 < v151);
          p21 = v152;
        } else {
          p21 = v150;
        }
        if p21 {
          let v153 = (v72 == 2u);
          if v153 {
            let v154 = ip[4][1];
            let v155 = v154 + v149;
            loop {
              let v156 = v155 >> 2u;
              let v157 = v156 * 4u;
              let v158 = v157 >> 2u;
              let v159 = IZB[(v158 * 4u) >> 2u];
              let v160 = v155 & 3u;
              let v161 = v160 * 8u;
              let v162 = v161 & 31u;
              let v163 = v159 >> v162;
              v164 = v163 & 255u;
              break;
            }
            let v165 = ip[0][1];
            let v166 = (v165 != 0u);
            if v166 {
              let v167 = v164 << 24u;
              let v168 = i32(v167);
              let v169 = v168 >> (u32(24i));
              p22 = v169;
            } else {
              let v170 = i32(v164);
              p22 = v170;
            }
            p23 = p22;
          } else {
            p23 = p5;
          }
          let v171 = ip[1][2];
          let v172 = (v171 != 0u);
          if v172 {
            let v173 = ip[2][0];
            let v174 = v149 * v173;
            let v175 = v174 + v147;
            p24 = v175;
          } else {
            let v176 = ip[2][0];
            let v177 = v147 * v176;
            let v178 = v177 + v149;
            p24 = v178;
          }
          let v179 = v53 + p24;
          loop {
            let v180 = v179 >> 2u;
            let v181 = v180 * 4u;
            let v182 = v181 >> 2u;
            let v183 = IB[(v182 * 4u) >> 2u];
            let v184 = v179 & 3u;
            let v185 = v184 * 8u;
            let v186 = v185 & 31u;
            let v187 = v183 >> v186;
            v188 = v187 & 255u;
            break;
          }
          let v189 = ip[0][1];
          let v190 = (v189 != 0u);
          if v190 {
            let v191 = v188 << 24u;
            let v192 = i32(v191);
            let v193 = v192 >> (u32(24i));
            p25 = v193;
          } else {
            let v194 = i32(v188);
            p25 = v194;
          }
          let v195 = p25 - p23;
          p26 = v195;
        } else {
          p26 = 0i;
        }
        let v196 = v145 * 64u;
        let v197 = v196 + v146;
        Bs[v197] = p26;
        continuing {
          let v198 = p14 + 1u;
          p14 = v198;
        }
      }
      workgroupBarrier();
      p15 = 0u;
      loop {
        let v199 = (p15 < 16u);
        if !(v199) {
          break;
        }
        let v200 = v45 * 16u;
        let v201 = v200 + p15;
        let v202 = As[v201];
        let v203 = v45 + 16u;
        let v204 = v203 * 16u;
        let v205 = v204 + p15;
        let v206 = As[v205];
        let v207 = v45 + 32u;
        let v208 = v207 * 16u;
        let v209 = v208 + p15;
        let v210 = As[v209];
        let v211 = v45 + 48u;
        let v212 = v211 * 16u;
        let v213 = v212 + p15;
        let v214 = As[v213];
        let v215 = p15 * 64u;
        let v216 = v215 + v44;
        let v217 = Bs[v216];
        let v218 = v216 + 16u;
        let v219 = Bs[v218];
        let v220 = v216 + 32u;
        let v221 = Bs[v220];
        let v222 = v216 + 48u;
        let v223 = Bs[v222];
        let v224 = l0_acc[0];
        let v225 = v202 * v217;
        let v226 = u32(v225);
        let v227 = v224 + v226;
        l0_acc[0] = v227;
        let v228 = l0_acc[1];
        let v229 = v202 * v219;
        let v230 = u32(v229);
        let v231 = v228 + v230;
        l0_acc[1] = v231;
        let v232 = l0_acc[2];
        let v233 = v202 * v221;
        let v234 = u32(v233);
        let v235 = v232 + v234;
        l0_acc[2] = v235;
        let v236 = l0_acc[3];
        let v237 = v202 * v223;
        let v238 = u32(v237);
        let v239 = v236 + v238;
        l0_acc[3] = v239;
        let v240 = l0_acc[4];
        let v241 = v206 * v217;
        let v242 = u32(v241);
        let v243 = v240 + v242;
        l0_acc[4] = v243;
        let v244 = l0_acc[5];
        let v245 = v206 * v219;
        let v246 = u32(v245);
        let v247 = v244 + v246;
        l0_acc[5] = v247;
        let v248 = l0_acc[6];
        let v249 = v206 * v221;
        let v250 = u32(v249);
        let v251 = v248 + v250;
        l0_acc[6] = v251;
        let v252 = l0_acc[7];
        let v253 = v206 * v223;
        let v254 = u32(v253);
        let v255 = v252 + v254;
        l0_acc[7] = v255;
        let v256 = l0_acc[8];
        let v257 = v210 * v217;
        let v258 = u32(v257);
        let v259 = v256 + v258;
        l0_acc[8] = v259;
        let v260 = l0_acc[9];
        let v261 = v210 * v219;
        let v262 = u32(v261);
        let v263 = v260 + v262;
        l0_acc[9] = v263;
        let v264 = l0_acc[10];
        let v265 = v210 * v221;
        let v266 = u32(v265);
        let v267 = v264 + v266;
        l0_acc[10] = v267;
        let v268 = l0_acc[11];
        let v269 = v210 * v223;
        let v270 = u32(v269);
        let v271 = v268 + v270;
        l0_acc[11] = v271;
        let v272 = l0_acc[12];
        let v273 = v214 * v217;
        let v274 = u32(v273);
        let v275 = v272 + v274;
        l0_acc[12] = v275;
        let v276 = l0_acc[13];
        let v277 = v214 * v219;
        let v278 = u32(v277);
        let v279 = v276 + v278;
        l0_acc[13] = v279;
        let v280 = l0_acc[14];
        let v281 = v214 * v221;
        let v282 = u32(v281);
        let v283 = v280 + v282;
        l0_acc[14] = v283;
        let v284 = l0_acc[15];
        let v285 = v214 * v223;
        let v286 = u32(v285);
        let v287 = v284 + v286;
        l0_acc[15] = v287;
        continuing {
          let v288 = p15 + 1u;
          p15 = v288;
        }
      }
      workgroupBarrier();
      continuing {
        let v289 = p7 + 16u;
        p7 = v289;
      }
    }
    p8 = 0u;
    loop {
      let v290 = (p8 < 4u);
      if !(v290) {
        break;
      }
      p9 = 0u;
      loop {
        let v291 = (p9 < 4u);
        if !(v291) {
          break;
        }
        let v292 = v39 * 64u;
        let v293 = v292 + v45;
        let v294 = 16u * p8;
        let v295 = v293 + v294;
        let v296 = v40 * 64u;
        let v297 = v296 + v44;
        let v298 = 16u * p9;
        let v299 = v297 + v298;
        let v300 = ip[0][2];
        let v301 = (v295 < v300);
        if v301 {
          let v302 = ip[0][3];
          let v303 = (v299 < v302);
          p10 = v303;
        } else {
          p10 = v301;
        }
        if p10 {
          let v304 = p8 * 4u;
          let v305 = v304 + p9;
          let v306 = l0_acc[v305];
          let v307 = ip[4][2];
          let v308 = (v307 != 0u);
          if v308 {
            let v309 = ip[4][3];
            let v310 = v309 + v299;
            let v311 = v310 * 4u;
            let v312 = v311 >> 2u;
            let v313 = IBI[(v312 * 4u) >> 2u];
            let v314 = v306 + v313;
            p11 = v314;
          } else {
            p11 = v306;
          }
          let v315 = ip[2][3];
          let v316 = v37 * v300;
          let v317 = v316 + v295;
          let v318 = ip[0][3];
          let v319 = v317 * v318;
          let v320 = v315 + v319;
          let v321 = v320 + v299;
          let v322 = ip[5][0];
          let v323 = (v322 == 0u);
          if v323 {
            let v324 = v321 * 4u;
            let v325 = v324 >> 2u;
            IC[(v325 * 4u) >> 2u] = p11;
          } else {
            let v326 = i32(p11);
            let v327 = f32(v326);
            let v328 = ip[5][2];
            let v329 = ip[5][1];
            let v330 = (v329 != 0u);
            if v330 {
              p12 = v299;
            } else {
              p12 = 0u;
            }
            let v331 = v328 + p12;
            let v332 = v331 * 4u;
            let v333 = v332 >> 2u;
            let v334 = ISC[(v333 * 4u) >> 2u];
            let v335 = bitcast<f32>(v334);
            let v336 = v327 * v335;
            let v337 = ip[5][3];
            let v338 = (v337 != 0u);
            if v338 {
              let v339 = ip[6][0];
              let v340 = v339 + v299;
              let v341 = v340 * 4u;
              let v342 = v341 >> 2u;
              let v343 = IFB[(v342 * 4u) >> 2u];
              let v344 = bitcast<f32>(v343);
              let v345 = v336 + v344;
              p13 = v345;
            } else {
              p13 = v336;
            }
            let v346 = v321 * 4u;
            let v347 = v346 >> 2u;
            let v348 = bitcast<u32>(p13);
            IC[(v347 * 4u) >> 2u] = v348;
          }
        }
        continuing {
          let v349 = p9 + 1u;
          p9 = v349;
        }
      }
      continuing {
        let v350 = p8 + 1u;
        p8 = v350;
      }
    }
    break;
  }
  return;
}
