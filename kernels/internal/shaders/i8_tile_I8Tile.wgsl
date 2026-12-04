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
  var v64: u32;
  var v82: u32;
  var v115: u32;
  var v134: u32;
  var v163: u32;
  var v187: u32;
  let v26 = a_I8Tile_gid;
  let v27 = a_I8Tile_tid;
  loop {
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
    let v40 = ip[1][1];
    let v41 = (v36 >= v40);
    if v41 {
      break;
    }
    let v42 = v27[0];
    let v43 = v42 % 16u;
    let v44 = v42 / 16u;
    let v45 = ip[2][1];
    let v46 = ip[3][0];
    let v47 = v36 * v46;
    let v48 = v45 + v47;
    let v49 = ip[2][2];
    let v50 = ip[3][1];
    let v51 = v36 * v50;
    let v52 = v49 + v51;
    let v53 = ip[3][2];
    let v54 = (v53 == 1u);
    if v54 {
      let v55 = ip[3][3];
      loop {
        let v56 = v55 >> 2u;
        let v57 = v56 * 4u;
        let v58 = v57 >> 2u;
        let v59 = IZA[(v58 * 4u) >> 2u];
        let v60 = v55 & 3u;
        let v61 = v60 * 8u;
        let v62 = v61 & 31u;
        let v63 = v59 >> v62;
        v64 = v63 & 255u;
        break;
      }
      let v65 = ip[0][0];
      let v66 = (v65 != 0u);
      if v66 {
        let v67 = v64 << 24u;
        let v68 = i32(v67);
        let v69 = v68 >> (u32(24i));
        p2 = v69;
      } else {
        let v70 = i32(v64);
        p2 = v70;
      }
      p3 = p2;
    } else {
      p3 = 0i;
    }
    let v71 = ip[4][0];
    let v72 = (v71 == 1u);
    if v72 {
      let v73 = ip[4][1];
      loop {
        let v74 = v73 >> 2u;
        let v75 = v74 * 4u;
        let v76 = v75 >> 2u;
        let v77 = IZB[(v76 * 4u) >> 2u];
        let v78 = v73 & 3u;
        let v79 = v78 * 8u;
        let v80 = v79 & 31u;
        let v81 = v77 >> v80;
        v82 = v81 & 255u;
        break;
      }
      let v83 = ip[0][1];
      let v84 = (v83 != 0u);
      if v84 {
        let v85 = v82 << 24u;
        let v86 = i32(v85);
        let v87 = v86 >> (u32(24i));
        p4 = v87;
      } else {
        let v88 = i32(v82);
        p4 = v88;
      }
      p5 = p4;
    } else {
      p5 = 0i;
    }
    l0_acc = array<u32, 16>();
    p6 = 0u;
    loop {
      let v89 = (p6 < 16u);
      if !(v89) {
        break;
      }
      l0_acc[p6] = 0u;
      continuing {
        let v90 = p6 + 1u;
        p6 = v90;
      }
    }
    p7 = 0u;
    loop {
      let v91 = ip[1][0];
      let v92 = (p7 < v91);
      if !(v92) {
        break;
      }
      p14 = 0u;
      loop {
        let v93 = (p14 < 4u);
        if !(v93) {
          break;
        }
        let v94 = p14 * 256u;
        let v95 = v42 + v94;
        let v96 = v95 / 16u;
        let v97 = v95 % 16u;
        let v98 = v38 * 64u;
        let v99 = v98 + v96;
        let v100 = p7 + v97;
        let v101 = ip[0][2];
        let v102 = (v99 < v101);
        if v102 {
          let v103 = (v100 < v91);
          p16 = v103;
        } else {
          p16 = v102;
        }
        if p16 {
          let v104 = (v53 == 2u);
          if v104 {
            let v105 = ip[3][3];
            let v106 = v105 + v99;
            loop {
              let v107 = v106 >> 2u;
              let v108 = v107 * 4u;
              let v109 = v108 >> 2u;
              let v110 = IZA[(v109 * 4u) >> 2u];
              let v111 = v106 & 3u;
              let v112 = v111 * 8u;
              let v113 = v112 & 31u;
              let v114 = v110 >> v113;
              v115 = v114 & 255u;
              break;
            }
            let v116 = ip[0][0];
            let v117 = (v116 != 0u);
            if v117 {
              let v118 = v115 << 24u;
              let v119 = i32(v118);
              let v120 = v119 >> (u32(24i));
              p17 = v120;
            } else {
              let v121 = i32(v115);
              p17 = v121;
            }
            p18 = p17;
          } else {
            p18 = p3;
          }
          let v122 = ip[1][3];
          let v123 = v99 * v122;
          let v124 = v48 + v123;
          let v125 = v124 + v100;
          loop {
            let v126 = v125 >> 2u;
            let v127 = v126 * 4u;
            let v128 = v127 >> 2u;
            let v129 = IA[(v128 * 4u) >> 2u];
            let v130 = v125 & 3u;
            let v131 = v130 * 8u;
            let v132 = v131 & 31u;
            let v133 = v129 >> v132;
            v134 = v133 & 255u;
            break;
          }
          let v135 = ip[0][0];
          let v136 = (v135 != 0u);
          if v136 {
            let v137 = v134 << 24u;
            let v138 = i32(v137);
            let v139 = v138 >> (u32(24i));
            p19 = v139;
          } else {
            let v140 = i32(v134);
            p19 = v140;
          }
          let v141 = p19 - p18;
          p20 = v141;
        } else {
          p20 = 0i;
        }
        let v142 = v96 * 16u;
        let v143 = v142 + v97;
        As[v143] = p20;
        let v144 = v95 / 64u;
        let v145 = v95 % 64u;
        let v146 = p7 + v144;
        let v147 = v39 * 64u;
        let v148 = v147 + v145;
        let v149 = (v146 < v91);
        if v149 {
          let v150 = ip[0][3];
          let v151 = (v148 < v150);
          p21 = v151;
        } else {
          p21 = v149;
        }
        if p21 {
          let v152 = (v71 == 2u);
          if v152 {
            let v153 = ip[4][1];
            let v154 = v153 + v148;
            loop {
              let v155 = v154 >> 2u;
              let v156 = v155 * 4u;
              let v157 = v156 >> 2u;
              let v158 = IZB[(v157 * 4u) >> 2u];
              let v159 = v154 & 3u;
              let v160 = v159 * 8u;
              let v161 = v160 & 31u;
              let v162 = v158 >> v161;
              v163 = v162 & 255u;
              break;
            }
            let v164 = ip[0][1];
            let v165 = (v164 != 0u);
            if v165 {
              let v166 = v163 << 24u;
              let v167 = i32(v166);
              let v168 = v167 >> (u32(24i));
              p22 = v168;
            } else {
              let v169 = i32(v163);
              p22 = v169;
            }
            p23 = p22;
          } else {
            p23 = p5;
          }
          let v170 = ip[1][2];
          let v171 = (v170 != 0u);
          if v171 {
            let v172 = ip[2][0];
            let v173 = v148 * v172;
            let v174 = v173 + v146;
            p24 = v174;
          } else {
            let v175 = ip[2][0];
            let v176 = v146 * v175;
            let v177 = v176 + v148;
            p24 = v177;
          }
          let v178 = v52 + p24;
          loop {
            let v179 = v178 >> 2u;
            let v180 = v179 * 4u;
            let v181 = v180 >> 2u;
            let v182 = IB[(v181 * 4u) >> 2u];
            let v183 = v178 & 3u;
            let v184 = v183 * 8u;
            let v185 = v184 & 31u;
            let v186 = v182 >> v185;
            v187 = v186 & 255u;
            break;
          }
          let v188 = ip[0][1];
          let v189 = (v188 != 0u);
          if v189 {
            let v190 = v187 << 24u;
            let v191 = i32(v190);
            let v192 = v191 >> (u32(24i));
            p25 = v192;
          } else {
            let v193 = i32(v187);
            p25 = v193;
          }
          let v194 = p25 - p23;
          p26 = v194;
        } else {
          p26 = 0i;
        }
        let v195 = v144 * 64u;
        let v196 = v195 + v145;
        Bs[v196] = p26;
        continuing {
          let v197 = p14 + 1u;
          p14 = v197;
        }
      }
      workgroupBarrier();
      p15 = 0u;
      loop {
        let v198 = (p15 < 16u);
        if !(v198) {
          break;
        }
        let v199 = v44 * 16u;
        let v200 = v199 + p15;
        let v201 = As[v200];
        let v202 = v44 + 16u;
        let v203 = v202 * 16u;
        let v204 = v203 + p15;
        let v205 = As[v204];
        let v206 = v44 + 32u;
        let v207 = v206 * 16u;
        let v208 = v207 + p15;
        let v209 = As[v208];
        let v210 = v44 + 48u;
        let v211 = v210 * 16u;
        let v212 = v211 + p15;
        let v213 = As[v212];
        let v214 = p15 * 64u;
        let v215 = v214 + v43;
        let v216 = Bs[v215];
        let v217 = v215 + 16u;
        let v218 = Bs[v217];
        let v219 = v215 + 32u;
        let v220 = Bs[v219];
        let v221 = v215 + 48u;
        let v222 = Bs[v221];
        let v223 = l0_acc[0];
        let v224 = v201 * v216;
        let v225 = u32(v224);
        let v226 = v223 + v225;
        l0_acc[0] = v226;
        let v227 = l0_acc[1];
        let v228 = v201 * v218;
        let v229 = u32(v228);
        let v230 = v227 + v229;
        l0_acc[1] = v230;
        let v231 = l0_acc[2];
        let v232 = v201 * v220;
        let v233 = u32(v232);
        let v234 = v231 + v233;
        l0_acc[2] = v234;
        let v235 = l0_acc[3];
        let v236 = v201 * v222;
        let v237 = u32(v236);
        let v238 = v235 + v237;
        l0_acc[3] = v238;
        let v239 = l0_acc[4];
        let v240 = v205 * v216;
        let v241 = u32(v240);
        let v242 = v239 + v241;
        l0_acc[4] = v242;
        let v243 = l0_acc[5];
        let v244 = v205 * v218;
        let v245 = u32(v244);
        let v246 = v243 + v245;
        l0_acc[5] = v246;
        let v247 = l0_acc[6];
        let v248 = v205 * v220;
        let v249 = u32(v248);
        let v250 = v247 + v249;
        l0_acc[6] = v250;
        let v251 = l0_acc[7];
        let v252 = v205 * v222;
        let v253 = u32(v252);
        let v254 = v251 + v253;
        l0_acc[7] = v254;
        let v255 = l0_acc[8];
        let v256 = v209 * v216;
        let v257 = u32(v256);
        let v258 = v255 + v257;
        l0_acc[8] = v258;
        let v259 = l0_acc[9];
        let v260 = v209 * v218;
        let v261 = u32(v260);
        let v262 = v259 + v261;
        l0_acc[9] = v262;
        let v263 = l0_acc[10];
        let v264 = v209 * v220;
        let v265 = u32(v264);
        let v266 = v263 + v265;
        l0_acc[10] = v266;
        let v267 = l0_acc[11];
        let v268 = v209 * v222;
        let v269 = u32(v268);
        let v270 = v267 + v269;
        l0_acc[11] = v270;
        let v271 = l0_acc[12];
        let v272 = v213 * v216;
        let v273 = u32(v272);
        let v274 = v271 + v273;
        l0_acc[12] = v274;
        let v275 = l0_acc[13];
        let v276 = v213 * v218;
        let v277 = u32(v276);
        let v278 = v275 + v277;
        l0_acc[13] = v278;
        let v279 = l0_acc[14];
        let v280 = v213 * v220;
        let v281 = u32(v280);
        let v282 = v279 + v281;
        l0_acc[14] = v282;
        let v283 = l0_acc[15];
        let v284 = v213 * v222;
        let v285 = u32(v284);
        let v286 = v283 + v285;
        l0_acc[15] = v286;
        continuing {
          let v287 = p15 + 1u;
          p15 = v287;
        }
      }
      workgroupBarrier();
      continuing {
        let v288 = p7 + 16u;
        p7 = v288;
      }
    }
    p8 = 0u;
    loop {
      let v289 = (p8 < 4u);
      if !(v289) {
        break;
      }
      p9 = 0u;
      loop {
        let v290 = (p9 < 4u);
        if !(v290) {
          break;
        }
        let v291 = v38 * 64u;
        let v292 = v291 + v44;
        let v293 = 16u * p8;
        let v294 = v292 + v293;
        let v295 = v39 * 64u;
        let v296 = v295 + v43;
        let v297 = 16u * p9;
        let v298 = v296 + v297;
        let v299 = ip[0][2];
        let v300 = (v294 < v299);
        if v300 {
          let v301 = ip[0][3];
          let v302 = (v298 < v301);
          p10 = v302;
        } else {
          p10 = v300;
        }
        if p10 {
          let v303 = p8 * 4u;
          let v304 = v303 + p9;
          let v305 = l0_acc[v304];
          let v306 = ip[4][2];
          let v307 = (v306 != 0u);
          if v307 {
            let v308 = ip[4][3];
            let v309 = v308 + v298;
            let v310 = v309 * 4u;
            let v311 = v310 >> 2u;
            let v312 = IBI[(v311 * 4u) >> 2u];
            let v313 = v305 + v312;
            p11 = v313;
          } else {
            p11 = v305;
          }
          let v314 = ip[2][3];
          let v315 = v36 * v299;
          let v316 = v315 + v294;
          let v317 = ip[0][3];
          let v318 = v316 * v317;
          let v319 = v314 + v318;
          let v320 = v319 + v298;
          let v321 = ip[5][0];
          let v322 = (v321 == 0u);
          if v322 {
            let v323 = v320 * 4u;
            let v324 = v323 >> 2u;
            IC[(v324 * 4u) >> 2u] = p11;
          } else {
            let v325 = i32(p11);
            let v326 = f32(v325);
            let v327 = ip[5][2];
            let v328 = ip[5][1];
            let v329 = (v328 != 0u);
            if v329 {
              p12 = v298;
            } else {
              p12 = 0u;
            }
            let v330 = v327 + p12;
            let v331 = v330 * 4u;
            let v332 = v331 >> 2u;
            let v333 = ISC[(v332 * 4u) >> 2u];
            let v334 = bitcast<f32>(v333);
            let v335 = v326 * v334;
            let v336 = ip[5][3];
            let v337 = (v336 != 0u);
            if v337 {
              let v338 = ip[6][0];
              let v339 = v338 + v298;
              let v340 = v339 * 4u;
              let v341 = v340 >> 2u;
              let v342 = IFB[(v341 * 4u) >> 2u];
              let v343 = bitcast<f32>(v342);
              let v344 = v335 + v343;
              p13 = v344;
            } else {
              p13 = v335;
            }
            let v345 = v320 * 4u;
            let v346 = v345 >> 2u;
            let v347 = bitcast<u32>(p13);
            IC[(v346 * 4u) >> 2u] = v347;
          }
        }
        continuing {
          let v348 = p9 + 1u;
          p9 = v348;
        }
      }
      continuing {
        let v349 = p8 + 1u;
        p8 = v349;
      }
    }
    break;
  }
  return;
}
