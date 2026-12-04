@group(0) @binding(5) var<uniform> kp: array<vec4<u32>, 5>;
@group(0) @binding(0) var<storage, read_write> K0: array<u32>;
@group(0) @binding(1) var<storage, read_write> K1: array<u32>;
@group(0) @binding(2) var<storage, read_write> K2: array<u32>;
@group(0) @binding(3) var<storage, read_write> K3: array<u32>;
@group(0) @binding(4) var<storage, read_write> KO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn MvConcat(@builtin(workgroup_id) a_MvConcat_gid: vec3<u32>, @builtin(local_invocation_id) a_MvConcat_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: bool;
  var p6: bool;
  var p7: u32;
  var p8: u32;
  var p9: u32;
  var p10: bool;
  var p11: bool;
  var p12: u32;
  var p13: u32;
  var p14: u32;
  var p15: u32;
  var p16: u32;
  var p17: u32;
  var p18: u32;
  var p19: u32;
  var p20: u32;
  var p21: u32;
  var p22: bool;
  var p23: u32;
  var p24: u32;
  var p25: u32;
  var p26: bool;
  var p27: bool;
  var p28: u32;
  var p29: u32;
  var p30: u32;
  var p31: u32;
  var v264: u32;
  let v31 = a_MvConcat_gid;
  let v32 = a_MvConcat_tid;
  loop {
    let v33 = kp[0][2];
    let v34 = (v33 == 8u);
    if v34 {
      let v35 = kp[0][3];
      let v36 = v31[1];
      let v37 = v36 * v35;
      let v38 = v31[0];
      let v39 = v37 + v38;
      let v40 = v39 * 256u;
      let v41 = v32[0];
      let v42 = v40 + v41;
      let v43 = kp[0][0];
      let v44 = (v42 >= v43);
      if v44 {
        break;
      }
      let v45 = kp[1][0];
      let v46 = v42 % v45;
      let v47 = v42 / v45;
      let v48 = kp[1][1];
      let v49 = v47 % v48;
      let v50 = v47 / v48;
      p23 = 0u;
      p24 = 4u;
      p25 = 0u;
      loop {
        let v51 = (p23 < 4u);
        if !(v51) {
          break;
        }
        let v52 = kp[1][2];
        let v53 = (p23 < v52);
        if v53 {
          let v54 = kp[(p23 * 4u + 32u) >> 4u][((p23 * 4u + 32u) >> 2u) & 3u];
          let v55 = (v49 >= v54);
          p26 = v55;
        } else {
          p26 = v53;
        }
        if p26 {
          let v56 = kp[(p23 * 4u + 32u) >> 4u][((p23 * 4u + 32u) >> 2u) & 3u];
          let v57 = kp[(p23 * 4u + 48u) >> 4u][((p23 * 4u + 48u) >> 2u) & 3u];
          let v58 = v56 + v57;
          let v59 = (v49 < v58);
          p27 = v59;
        } else {
          p27 = p26;
        }
        if p27 {
          let v60 = kp[(p23 * 4u + 64u) >> 4u][((p23 * 4u + 64u) >> 2u) & 3u];
          let v61 = kp[(p23 * 4u + 48u) >> 4u][((p23 * 4u + 48u) >> 2u) & 3u];
          let v62 = v50 * v61;
          let v63 = kp[(p23 * 4u + 32u) >> 4u][((p23 * 4u + 32u) >> 2u) & 3u];
          let v64 = v49 - v63;
          let v65 = v62 + v64;
          let v66 = v65 * v45;
          let v67 = v60 + v66;
          let v68 = v67 + v46;
          p28 = p23;
          p29 = v68;
        } else {
          p28 = p24;
          p29 = p25;
        }
        continuing {
          let v69 = p23 + 1u;
          p23 = v69;
          p24 = p28;
          p25 = p29;
        }
      }
      let v70 = (p24 < 4u);
      if v70 {
        let v71 = kp[0][1];
        let v72 = v71 + v42;
        loop {
          let v73 = (p24 == 0u);
          if v73 {
            let v74 = p25 * 8u;
            let v75 = v74 >> 2u;
            let v76 = K0[(v75 * 4u) >> 2u];
            let v77 = v74 + 4u;
            let v78 = v77 >> 2u;
            let v79 = K0[(v78 * 4u) >> 2u];
            p30 = v76;
            p31 = v79;
            break;
          }
          let v80 = (p24 == 1u);
          if v80 {
            let v81 = p25 * 8u;
            let v82 = v81 >> 2u;
            let v83 = K1[(v82 * 4u) >> 2u];
            let v84 = v81 + 4u;
            let v85 = v84 >> 2u;
            let v86 = K1[(v85 * 4u) >> 2u];
            p30 = v83;
            p31 = v86;
            break;
          }
          let v87 = (p24 == 2u);
          if v87 {
            let v88 = p25 * 8u;
            let v89 = v88 >> 2u;
            let v90 = K2[(v89 * 4u) >> 2u];
            let v91 = v88 + 4u;
            let v92 = v91 >> 2u;
            let v93 = K2[(v92 * 4u) >> 2u];
            p30 = v90;
            p31 = v93;
            break;
          }
          let v94 = p25 * 8u;
          let v95 = v94 >> 2u;
          let v96 = K3[(v95 * 4u) >> 2u];
          let v97 = v94 + 4u;
          let v98 = v97 >> 2u;
          let v99 = K3[(v98 * 4u) >> 2u];
          p30 = v96;
          p31 = v99;
          break;
        }
        let v100 = v72 * 8u;
        let v101 = v100 >> 2u;
        KO[(v101 * 4u) >> 2u] = p30;
        let v102 = v100 + 4u;
        let v103 = v102 >> 2u;
        KO[(v103 * 4u) >> 2u] = p31;
      }
      break;
    }
    let v104 = 4u / v33;
    let v105 = kp[0][3];
    let v106 = v31[1];
    let v107 = v106 * v105;
    let v108 = v31[0];
    let v109 = v107 + v108;
    let v110 = v109 * 256u;
    let v111 = v32[0];
    let v112 = v110 + v111;
    let v113 = kp[0][1];
    let v114 = v113 / v104;
    let v115 = v112 + v114;
    let v116 = v115 * v104;
    let v117 = kp[0][0];
    let v118 = v113 + v117;
    let v119 = (v116 >= v118);
    if v119 {
      break;
    }
    let v120 = (v104 > 1u);
    if v120 {
      let v121 = v115 * 4u;
      let v122 = v121 >> 2u;
      let v123 = KO[(v122 * 4u) >> 2u];
      p1 = v123;
    } else {
      p1 = 0u;
    }
    p2 = p1;
    p3 = false;
    p4 = 0u;
    loop {
      let v124 = (p4 < v104);
      if !(v124) {
        break;
      }
      let v125 = v116 + p4;
      let v126 = i32(v125);
      let v127 = i32(v113);
      let v128 = v126 - v127;
      let v129 = (v128 < 0i);
      if v129 {
        p6 = v129;
      } else {
        let v130 = i32(v117);
        let v131 = (v128 >= v130);
        p6 = v131;
      }
      if p6 {
        p21 = p2;
        p22 = p3;
        continue;
      }
      let v132 = u32(v128);
      let v133 = kp[1][0];
      let v134 = v132 % v133;
      let v135 = v132 / v133;
      let v136 = kp[1][1];
      let v137 = v135 % v136;
      let v138 = v135 / v136;
      p7 = 0u;
      p8 = 4u;
      p9 = 0u;
      loop {
        let v139 = (p7 < 4u);
        if !(v139) {
          break;
        }
        let v140 = kp[1][2];
        let v141 = (p7 < v140);
        if v141 {
          let v142 = kp[(p7 * 4u + 32u) >> 4u][((p7 * 4u + 32u) >> 2u) & 3u];
          let v143 = (v137 >= v142);
          p10 = v143;
        } else {
          p10 = v141;
        }
        if p10 {
          let v144 = kp[(p7 * 4u + 32u) >> 4u][((p7 * 4u + 32u) >> 2u) & 3u];
          let v145 = kp[(p7 * 4u + 48u) >> 4u][((p7 * 4u + 48u) >> 2u) & 3u];
          let v146 = v144 + v145;
          let v147 = (v137 < v146);
          p11 = v147;
        } else {
          p11 = p10;
        }
        if p11 {
          let v148 = kp[(p7 * 4u + 64u) >> 4u][((p7 * 4u + 64u) >> 2u) & 3u];
          let v149 = kp[(p7 * 4u + 48u) >> 4u][((p7 * 4u + 48u) >> 2u) & 3u];
          let v150 = v138 * v149;
          let v151 = kp[(p7 * 4u + 32u) >> 4u][((p7 * 4u + 32u) >> 2u) & 3u];
          let v152 = v137 - v151;
          let v153 = v150 + v152;
          let v154 = v153 * v133;
          let v155 = v148 + v154;
          let v156 = v155 + v134;
          p12 = p7;
          p13 = v156;
        } else {
          p12 = p8;
          p13 = p9;
        }
        continuing {
          let v157 = p7 + 1u;
          p7 = v157;
          p8 = p12;
          p9 = p13;
        }
      }
      let v158 = (p8 >= 4u);
      if v158 {
        p21 = p2;
        p22 = p3;
        continue;
      }
      loop {
        if v34 {
          p18 = 0u;
          break;
        }
        let v159 = (p8 == 0u);
        if v159 {
          loop {
            let v160 = (v33 == 4u);
            if v160 {
              let v161 = p9 * 4u;
              let v162 = v161 >> 2u;
              let v163 = K0[(v162 * 4u) >> 2u];
              p17 = v163;
              break;
            }
            let v164 = (v33 == 2u);
            if v164 {
              let v165 = p9 >> 1u;
              let v166 = v165 * 4u;
              let v167 = v166 >> 2u;
              let v168 = K0[(v167 * 4u) >> 2u];
              let v169 = p9 & 1u;
              let v170 = v169 * 16u;
              let v171 = v170 & 31u;
              let v172 = v168 >> v171;
              let v173 = v172 & 65535u;
              p17 = v173;
              break;
            }
            let v174 = p9 >> 2u;
            let v175 = v174 * 4u;
            let v176 = v175 >> 2u;
            let v177 = K0[(v176 * 4u) >> 2u];
            let v178 = p9 & 3u;
            let v179 = v178 * 8u;
            let v180 = v179 & 31u;
            let v181 = v177 >> v180;
            let v182 = v181 & 255u;
            p17 = v182;
            break;
          }
          p18 = p17;
          break;
        }
        let v183 = (p8 == 1u);
        if v183 {
          loop {
            let v184 = (v33 == 4u);
            if v184 {
              let v185 = p9 * 4u;
              let v186 = v185 >> 2u;
              let v187 = K1[(v186 * 4u) >> 2u];
              p16 = v187;
              break;
            }
            let v188 = (v33 == 2u);
            if v188 {
              let v189 = p9 >> 1u;
              let v190 = v189 * 4u;
              let v191 = v190 >> 2u;
              let v192 = K1[(v191 * 4u) >> 2u];
              let v193 = p9 & 1u;
              let v194 = v193 * 16u;
              let v195 = v194 & 31u;
              let v196 = v192 >> v195;
              let v197 = v196 & 65535u;
              p16 = v197;
              break;
            }
            let v198 = p9 >> 2u;
            let v199 = v198 * 4u;
            let v200 = v199 >> 2u;
            let v201 = K1[(v200 * 4u) >> 2u];
            let v202 = p9 & 3u;
            let v203 = v202 * 8u;
            let v204 = v203 & 31u;
            let v205 = v201 >> v204;
            let v206 = v205 & 255u;
            p16 = v206;
            break;
          }
          p18 = p16;
          break;
        }
        let v207 = (p8 == 2u);
        if v207 {
          loop {
            let v208 = (v33 == 4u);
            if v208 {
              let v209 = p9 * 4u;
              let v210 = v209 >> 2u;
              let v211 = K2[(v210 * 4u) >> 2u];
              p15 = v211;
              break;
            }
            let v212 = (v33 == 2u);
            if v212 {
              let v213 = p9 >> 1u;
              let v214 = v213 * 4u;
              let v215 = v214 >> 2u;
              let v216 = K2[(v215 * 4u) >> 2u];
              let v217 = p9 & 1u;
              let v218 = v217 * 16u;
              let v219 = v218 & 31u;
              let v220 = v216 >> v219;
              let v221 = v220 & 65535u;
              p15 = v221;
              break;
            }
            let v222 = p9 >> 2u;
            let v223 = v222 * 4u;
            let v224 = v223 >> 2u;
            let v225 = K2[(v224 * 4u) >> 2u];
            let v226 = p9 & 3u;
            let v227 = v226 * 8u;
            let v228 = v227 & 31u;
            let v229 = v225 >> v228;
            let v230 = v229 & 255u;
            p15 = v230;
            break;
          }
          p18 = p15;
          break;
        }
        loop {
          let v231 = (v33 == 4u);
          if v231 {
            let v232 = p9 * 4u;
            let v233 = v232 >> 2u;
            let v234 = K3[(v233 * 4u) >> 2u];
            p14 = v234;
            break;
          }
          let v235 = (v33 == 2u);
          if v235 {
            let v236 = p9 >> 1u;
            let v237 = v236 * 4u;
            let v238 = v237 >> 2u;
            let v239 = K3[(v238 * 4u) >> 2u];
            let v240 = p9 & 1u;
            let v241 = v240 * 16u;
            let v242 = v241 & 31u;
            let v243 = v239 >> v242;
            let v244 = v243 & 65535u;
            p14 = v244;
            break;
          }
          let v245 = p9 >> 2u;
          let v246 = v245 * 4u;
          let v247 = v246 >> 2u;
          let v248 = K3[(v247 * 4u) >> 2u];
          let v249 = p9 & 3u;
          let v250 = v249 * 8u;
          let v251 = v250 & 31u;
          let v252 = v248 >> v251;
          let v253 = v252 & 255u;
          p14 = v253;
          break;
        }
        p18 = p14;
        break;
      }
      if v120 {
        let v254 = v33 * 8u;
        let v255 = p4 * v254;
        let v256 = (v33 == 2u);
        if v256 {
          p19 = 65535u;
        } else {
          p19 = 255u;
        }
        let v257 = v255 & 31u;
        let v258 = p19 << v257;
        let v259 = ~v258;
        let v260 = p2 & v259;
        let v261 = p18 << v257;
        let v262 = v261 & v258;
        let v263 = v260 | v262;
        p20 = v263;
      } else {
        p20 = p18;
      }
      p21 = p20;
      p22 = true;
      continuing {
        v264 = p4 + 1u;
        p2 = p21;
        p3 = p22;
        p4 = v264;
      }
    }
    if p3 {
      p5 = p3;
    } else {
      p5 = v120;
    }
    if p5 {
      let v265 = v115 * 4u;
      let v266 = v265 >> 2u;
      KO[(v266 * 4u) >> 2u] = p2;
    }
    break;
  }
  return;
}
