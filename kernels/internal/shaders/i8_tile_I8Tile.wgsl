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
  var v62: u32;
  var v80: u32;
  var v113: u32;
  var v132: u32;
  var v161: u32;
  var v185: u32;
  let v26 = a_I8Tile_gid;
  let v27 = a_I8Tile_tid;
  let v28 = v26[1];
  let v29 = ip[6][1];
  let v30 = v28 * v29;
  let v31 = v26[0];
  let v32 = v30 + v31;
  let v33 = ip[6][2];
  let v34 = ip[6][3];
  let v35 = v33 * v34;
  let v36 = v32 / v35;
  let v37 = v32 % v35;
  let v38 = v37 / v34;
  let v39 = v37 % v34;
  let v40 = v27[0];
  let v41 = v40 % 16u;
  let v42 = v40 / 16u;
  let v43 = ip[2][1];
  let v44 = ip[3][0];
  let v45 = v36 * v44;
  let v46 = v43 + v45;
  let v47 = ip[2][2];
  let v48 = ip[3][1];
  let v49 = v36 * v48;
  let v50 = v47 + v49;
  let v51 = ip[3][2];
  let v52 = (v51 == 1u);
  if v52 {
    let v53 = ip[3][3];
    loop {
      let v54 = v53 >> 2u;
      let v55 = v54 * 4u;
      let v56 = v55 >> 2u;
      let v57 = IZA[(v56 * 4u) >> 2u];
      let v58 = v53 & 3u;
      let v59 = v58 * 8u;
      let v60 = v59 & 31u;
      let v61 = v57 >> v60;
      v62 = v61 & 255u;
      break;
    }
    let v63 = ip[0][0];
    let v64 = (v63 != 0u);
    if v64 {
      let v65 = v62 << 24u;
      let v66 = i32(v65);
      let v67 = v66 >> (u32(24i));
      p2 = v67;
    } else {
      let v68 = i32(v62);
      p2 = v68;
    }
    p3 = p2;
  } else {
    p3 = 0i;
  }
  let v69 = ip[4][0];
  let v70 = (v69 == 1u);
  if v70 {
    let v71 = ip[4][1];
    loop {
      let v72 = v71 >> 2u;
      let v73 = v72 * 4u;
      let v74 = v73 >> 2u;
      let v75 = IZB[(v74 * 4u) >> 2u];
      let v76 = v71 & 3u;
      let v77 = v76 * 8u;
      let v78 = v77 & 31u;
      let v79 = v75 >> v78;
      v80 = v79 & 255u;
      break;
    }
    let v81 = ip[0][1];
    let v82 = (v81 != 0u);
    if v82 {
      let v83 = v80 << 24u;
      let v84 = i32(v83);
      let v85 = v84 >> (u32(24i));
      p4 = v85;
    } else {
      let v86 = i32(v80);
      p4 = v86;
    }
    p5 = p4;
  } else {
    p5 = 0i;
  }
  l0_acc = array<u32, 16>();
  p6 = 0u;
  loop {
    let v87 = (p6 < 16u);
    if !(v87) {
      break;
    }
    l0_acc[p6] = 0u;
    continuing {
      let v88 = p6 + 1u;
      p6 = v88;
    }
  }
  p7 = 0u;
  loop {
    let v89 = ip[1][0];
    let v90 = (p7 < v89);
    if !(v90) {
      break;
    }
    p14 = 0u;
    loop {
      let v91 = (p14 < 4u);
      if !(v91) {
        break;
      }
      let v92 = p14 * 256u;
      let v93 = v40 + v92;
      let v94 = v93 / 16u;
      let v95 = v93 % 16u;
      let v96 = v38 * 64u;
      let v97 = v96 + v94;
      let v98 = p7 + v95;
      let v99 = ip[0][2];
      let v100 = (v97 < v99);
      if v100 {
        let v101 = (v98 < v89);
        p16 = v101;
      } else {
        p16 = v100;
      }
      if p16 {
        let v102 = (v51 == 2u);
        if v102 {
          let v103 = ip[3][3];
          let v104 = v103 + v97;
          loop {
            let v105 = v104 >> 2u;
            let v106 = v105 * 4u;
            let v107 = v106 >> 2u;
            let v108 = IZA[(v107 * 4u) >> 2u];
            let v109 = v104 & 3u;
            let v110 = v109 * 8u;
            let v111 = v110 & 31u;
            let v112 = v108 >> v111;
            v113 = v112 & 255u;
            break;
          }
          let v114 = ip[0][0];
          let v115 = (v114 != 0u);
          if v115 {
            let v116 = v113 << 24u;
            let v117 = i32(v116);
            let v118 = v117 >> (u32(24i));
            p17 = v118;
          } else {
            let v119 = i32(v113);
            p17 = v119;
          }
          p18 = p17;
        } else {
          p18 = p3;
        }
        let v120 = ip[1][3];
        let v121 = v97 * v120;
        let v122 = v46 + v121;
        let v123 = v122 + v98;
        loop {
          let v124 = v123 >> 2u;
          let v125 = v124 * 4u;
          let v126 = v125 >> 2u;
          let v127 = IA[(v126 * 4u) >> 2u];
          let v128 = v123 & 3u;
          let v129 = v128 * 8u;
          let v130 = v129 & 31u;
          let v131 = v127 >> v130;
          v132 = v131 & 255u;
          break;
        }
        let v133 = ip[0][0];
        let v134 = (v133 != 0u);
        if v134 {
          let v135 = v132 << 24u;
          let v136 = i32(v135);
          let v137 = v136 >> (u32(24i));
          p19 = v137;
        } else {
          let v138 = i32(v132);
          p19 = v138;
        }
        let v139 = p19 - p18;
        p20 = v139;
      } else {
        p20 = 0i;
      }
      let v140 = v94 * 16u;
      let v141 = v140 + v95;
      As[v141] = p20;
      let v142 = v93 / 64u;
      let v143 = v93 % 64u;
      let v144 = p7 + v142;
      let v145 = v39 * 64u;
      let v146 = v145 + v143;
      let v147 = (v144 < v89);
      if v147 {
        let v148 = ip[0][3];
        let v149 = (v146 < v148);
        p21 = v149;
      } else {
        p21 = v147;
      }
      if p21 {
        let v150 = (v69 == 2u);
        if v150 {
          let v151 = ip[4][1];
          let v152 = v151 + v146;
          loop {
            let v153 = v152 >> 2u;
            let v154 = v153 * 4u;
            let v155 = v154 >> 2u;
            let v156 = IZB[(v155 * 4u) >> 2u];
            let v157 = v152 & 3u;
            let v158 = v157 * 8u;
            let v159 = v158 & 31u;
            let v160 = v156 >> v159;
            v161 = v160 & 255u;
            break;
          }
          let v162 = ip[0][1];
          let v163 = (v162 != 0u);
          if v163 {
            let v164 = v161 << 24u;
            let v165 = i32(v164);
            let v166 = v165 >> (u32(24i));
            p22 = v166;
          } else {
            let v167 = i32(v161);
            p22 = v167;
          }
          p23 = p22;
        } else {
          p23 = p5;
        }
        let v168 = ip[1][2];
        let v169 = (v168 != 0u);
        if v169 {
          let v170 = ip[2][0];
          let v171 = v146 * v170;
          let v172 = v171 + v144;
          p24 = v172;
        } else {
          let v173 = ip[2][0];
          let v174 = v144 * v173;
          let v175 = v174 + v146;
          p24 = v175;
        }
        let v176 = v50 + p24;
        loop {
          let v177 = v176 >> 2u;
          let v178 = v177 * 4u;
          let v179 = v178 >> 2u;
          let v180 = IB[(v179 * 4u) >> 2u];
          let v181 = v176 & 3u;
          let v182 = v181 * 8u;
          let v183 = v182 & 31u;
          let v184 = v180 >> v183;
          v185 = v184 & 255u;
          break;
        }
        let v186 = ip[0][1];
        let v187 = (v186 != 0u);
        if v187 {
          let v188 = v185 << 24u;
          let v189 = i32(v188);
          let v190 = v189 >> (u32(24i));
          p25 = v190;
        } else {
          let v191 = i32(v185);
          p25 = v191;
        }
        let v192 = p25 - p23;
        p26 = v192;
      } else {
        p26 = 0i;
      }
      let v193 = v142 * 64u;
      let v194 = v193 + v143;
      Bs[v194] = p26;
      continuing {
        let v195 = p14 + 1u;
        p14 = v195;
      }
    }
    workgroupBarrier();
    p15 = 0u;
    loop {
      let v196 = (p15 < 16u);
      if !(v196) {
        break;
      }
      let v197 = v42 * 16u;
      let v198 = v197 + p15;
      let v199 = As[v198];
      let v200 = v42 + 16u;
      let v201 = v200 * 16u;
      let v202 = v201 + p15;
      let v203 = As[v202];
      let v204 = v42 + 32u;
      let v205 = v204 * 16u;
      let v206 = v205 + p15;
      let v207 = As[v206];
      let v208 = v42 + 48u;
      let v209 = v208 * 16u;
      let v210 = v209 + p15;
      let v211 = As[v210];
      let v212 = p15 * 64u;
      let v213 = v212 + v41;
      let v214 = Bs[v213];
      let v215 = v213 + 16u;
      let v216 = Bs[v215];
      let v217 = v213 + 32u;
      let v218 = Bs[v217];
      let v219 = v213 + 48u;
      let v220 = Bs[v219];
      let v221 = l0_acc[0];
      let v222 = v199 * v214;
      let v223 = u32(v222);
      let v224 = v221 + v223;
      l0_acc[0] = v224;
      let v225 = l0_acc[1];
      let v226 = v199 * v216;
      let v227 = u32(v226);
      let v228 = v225 + v227;
      l0_acc[1] = v228;
      let v229 = l0_acc[2];
      let v230 = v199 * v218;
      let v231 = u32(v230);
      let v232 = v229 + v231;
      l0_acc[2] = v232;
      let v233 = l0_acc[3];
      let v234 = v199 * v220;
      let v235 = u32(v234);
      let v236 = v233 + v235;
      l0_acc[3] = v236;
      let v237 = l0_acc[4];
      let v238 = v203 * v214;
      let v239 = u32(v238);
      let v240 = v237 + v239;
      l0_acc[4] = v240;
      let v241 = l0_acc[5];
      let v242 = v203 * v216;
      let v243 = u32(v242);
      let v244 = v241 + v243;
      l0_acc[5] = v244;
      let v245 = l0_acc[6];
      let v246 = v203 * v218;
      let v247 = u32(v246);
      let v248 = v245 + v247;
      l0_acc[6] = v248;
      let v249 = l0_acc[7];
      let v250 = v203 * v220;
      let v251 = u32(v250);
      let v252 = v249 + v251;
      l0_acc[7] = v252;
      let v253 = l0_acc[8];
      let v254 = v207 * v214;
      let v255 = u32(v254);
      let v256 = v253 + v255;
      l0_acc[8] = v256;
      let v257 = l0_acc[9];
      let v258 = v207 * v216;
      let v259 = u32(v258);
      let v260 = v257 + v259;
      l0_acc[9] = v260;
      let v261 = l0_acc[10];
      let v262 = v207 * v218;
      let v263 = u32(v262);
      let v264 = v261 + v263;
      l0_acc[10] = v264;
      let v265 = l0_acc[11];
      let v266 = v207 * v220;
      let v267 = u32(v266);
      let v268 = v265 + v267;
      l0_acc[11] = v268;
      let v269 = l0_acc[12];
      let v270 = v211 * v214;
      let v271 = u32(v270);
      let v272 = v269 + v271;
      l0_acc[12] = v272;
      let v273 = l0_acc[13];
      let v274 = v211 * v216;
      let v275 = u32(v274);
      let v276 = v273 + v275;
      l0_acc[13] = v276;
      let v277 = l0_acc[14];
      let v278 = v211 * v218;
      let v279 = u32(v278);
      let v280 = v277 + v279;
      l0_acc[14] = v280;
      let v281 = l0_acc[15];
      let v282 = v211 * v220;
      let v283 = u32(v282);
      let v284 = v281 + v283;
      l0_acc[15] = v284;
      continuing {
        let v285 = p15 + 1u;
        p15 = v285;
      }
    }
    workgroupBarrier();
    continuing {
      let v286 = p7 + 16u;
      p7 = v286;
    }
  }
  p8 = 0u;
  loop {
    let v287 = (p8 < 4u);
    if !(v287) {
      break;
    }
    p9 = 0u;
    loop {
      let v288 = (p9 < 4u);
      if !(v288) {
        break;
      }
      let v289 = v38 * 64u;
      let v290 = v289 + v42;
      let v291 = 16u * p8;
      let v292 = v290 + v291;
      let v293 = v39 * 64u;
      let v294 = v293 + v41;
      let v295 = 16u * p9;
      let v296 = v294 + v295;
      let v297 = ip[0][2];
      let v298 = (v292 < v297);
      if v298 {
        let v299 = ip[0][3];
        let v300 = (v296 < v299);
        p10 = v300;
      } else {
        p10 = v298;
      }
      if p10 {
        let v301 = p8 * 4u;
        let v302 = v301 + p9;
        let v303 = l0_acc[v302];
        let v304 = ip[4][2];
        let v305 = (v304 != 0u);
        if v305 {
          let v306 = ip[4][3];
          let v307 = v306 + v296;
          let v308 = v307 * 4u;
          let v309 = v308 >> 2u;
          let v310 = IBI[(v309 * 4u) >> 2u];
          let v311 = v303 + v310;
          p11 = v311;
        } else {
          p11 = v303;
        }
        let v312 = ip[2][3];
        let v313 = v36 * v297;
        let v314 = v313 + v292;
        let v315 = ip[0][3];
        let v316 = v314 * v315;
        let v317 = v312 + v316;
        let v318 = v317 + v296;
        let v319 = ip[5][0];
        let v320 = (v319 == 0u);
        if v320 {
          let v321 = v318 * 4u;
          let v322 = v321 >> 2u;
          IC[(v322 * 4u) >> 2u] = p11;
        } else {
          let v323 = i32(p11);
          let v324 = f32(v323);
          let v325 = ip[5][2];
          let v326 = ip[5][1];
          let v327 = (v326 != 0u);
          if v327 {
            p12 = v296;
          } else {
            p12 = 0u;
          }
          let v328 = v325 + p12;
          let v329 = v328 * 4u;
          let v330 = v329 >> 2u;
          let v331 = ISC[(v330 * 4u) >> 2u];
          let v332 = bitcast<f32>(v331);
          let v333 = v324 * v332;
          let v334 = ip[5][3];
          let v335 = (v334 != 0u);
          if v335 {
            let v336 = ip[6][0];
            let v337 = v336 + v296;
            let v338 = v337 * 4u;
            let v339 = v338 >> 2u;
            let v340 = IFB[(v339 * 4u) >> 2u];
            let v341 = bitcast<f32>(v340);
            let v342 = v333 + v341;
            p13 = v342;
          } else {
            p13 = v333;
          }
          let v343 = v318 * 4u;
          let v344 = v343 >> 2u;
          let v345 = bitcast<u32>(p13);
          IC[(v344 * 4u) >> 2u] = v345;
        }
      }
      continuing {
        let v346 = p9 + 1u;
        p9 = v346;
      }
    }
    continuing {
      let v347 = p8 + 1u;
      p8 = v347;
    }
  }
  return;
}
