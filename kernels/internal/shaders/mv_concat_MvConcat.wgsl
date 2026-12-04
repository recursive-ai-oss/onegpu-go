var<private> kErfInv: array<f32, 80>;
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
  var v265: u32;
  let v31 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v31;
  let v32 = a_MvConcat_gid;
  let v33 = a_MvConcat_tid;
  loop {
    let v34 = kp[0][2];
    let v35 = (v34 == 8u);
    if v35 {
      let v36 = kp[0][3];
      let v37 = v32[1];
      let v38 = v37 * v36;
      let v39 = v32[0];
      let v40 = v38 + v39;
      let v41 = v40 * 256u;
      let v42 = v33[0];
      let v43 = v41 + v42;
      let v44 = kp[0][0];
      let v45 = (v43 >= v44);
      if v45 {
        break;
      }
      let v46 = kp[1][0];
      let v47 = v43 % v46;
      let v48 = v43 / v46;
      let v49 = kp[1][1];
      let v50 = v48 % v49;
      let v51 = v48 / v49;
      p23 = 0u;
      p24 = 4u;
      p25 = 0u;
      loop {
        let v52 = (p23 < 4u);
        if !(v52) {
          break;
        }
        let v53 = kp[1][2];
        let v54 = (p23 < v53);
        if v54 {
          let v55 = kp[(p23 * 4u + 32u) >> 4u][((p23 * 4u + 32u) >> 2u) & 3u];
          let v56 = (v50 >= v55);
          p26 = v56;
        } else {
          p26 = v54;
        }
        if p26 {
          let v57 = kp[(p23 * 4u + 32u) >> 4u][((p23 * 4u + 32u) >> 2u) & 3u];
          let v58 = kp[(p23 * 4u + 48u) >> 4u][((p23 * 4u + 48u) >> 2u) & 3u];
          let v59 = v57 + v58;
          let v60 = (v50 < v59);
          p27 = v60;
        } else {
          p27 = p26;
        }
        if p27 {
          let v61 = kp[(p23 * 4u + 64u) >> 4u][((p23 * 4u + 64u) >> 2u) & 3u];
          let v62 = kp[(p23 * 4u + 48u) >> 4u][((p23 * 4u + 48u) >> 2u) & 3u];
          let v63 = v51 * v62;
          let v64 = kp[(p23 * 4u + 32u) >> 4u][((p23 * 4u + 32u) >> 2u) & 3u];
          let v65 = v50 - v64;
          let v66 = v63 + v65;
          let v67 = v66 * v46;
          let v68 = v61 + v67;
          let v69 = v68 + v47;
          p28 = p23;
          p29 = v69;
        } else {
          p28 = p24;
          p29 = p25;
        }
        continuing {
          let v70 = p23 + 1u;
          p23 = v70;
          p24 = p28;
          p25 = p29;
        }
      }
      let v71 = (p24 < 4u);
      if v71 {
        let v72 = kp[0][1];
        let v73 = v72 + v43;
        loop {
          let v74 = (p24 == 0u);
          if v74 {
            let v75 = p25 * 8u;
            let v76 = v75 >> 2u;
            let v77 = K0[(v76 * 4u) >> 2u];
            let v78 = v75 + 4u;
            let v79 = v78 >> 2u;
            let v80 = K0[(v79 * 4u) >> 2u];
            p30 = v77;
            p31 = v80;
            break;
          }
          let v81 = (p24 == 1u);
          if v81 {
            let v82 = p25 * 8u;
            let v83 = v82 >> 2u;
            let v84 = K1[(v83 * 4u) >> 2u];
            let v85 = v82 + 4u;
            let v86 = v85 >> 2u;
            let v87 = K1[(v86 * 4u) >> 2u];
            p30 = v84;
            p31 = v87;
            break;
          }
          let v88 = (p24 == 2u);
          if v88 {
            let v89 = p25 * 8u;
            let v90 = v89 >> 2u;
            let v91 = K2[(v90 * 4u) >> 2u];
            let v92 = v89 + 4u;
            let v93 = v92 >> 2u;
            let v94 = K2[(v93 * 4u) >> 2u];
            p30 = v91;
            p31 = v94;
            break;
          }
          let v95 = p25 * 8u;
          let v96 = v95 >> 2u;
          let v97 = K3[(v96 * 4u) >> 2u];
          let v98 = v95 + 4u;
          let v99 = v98 >> 2u;
          let v100 = K3[(v99 * 4u) >> 2u];
          p30 = v97;
          p31 = v100;
          break;
        }
        let v101 = v73 * 8u;
        let v102 = v101 >> 2u;
        KO[(v102 * 4u) >> 2u] = p30;
        let v103 = v101 + 4u;
        let v104 = v103 >> 2u;
        KO[(v104 * 4u) >> 2u] = p31;
      }
      break;
    }
    let v105 = 4u / v34;
    let v106 = kp[0][3];
    let v107 = v32[1];
    let v108 = v107 * v106;
    let v109 = v32[0];
    let v110 = v108 + v109;
    let v111 = v110 * 256u;
    let v112 = v33[0];
    let v113 = v111 + v112;
    let v114 = kp[0][1];
    let v115 = v114 / v105;
    let v116 = v113 + v115;
    let v117 = v116 * v105;
    let v118 = kp[0][0];
    let v119 = v114 + v118;
    let v120 = (v117 >= v119);
    if v120 {
      break;
    }
    let v121 = (v105 > 1u);
    if v121 {
      let v122 = v116 * 4u;
      let v123 = v122 >> 2u;
      let v124 = KO[(v123 * 4u) >> 2u];
      p1 = v124;
    } else {
      p1 = 0u;
    }
    p2 = p1;
    p3 = false;
    p4 = 0u;
    loop {
      let v125 = (p4 < v105);
      if !(v125) {
        break;
      }
      let v126 = v117 + p4;
      let v127 = i32(v126);
      let v128 = i32(v114);
      let v129 = v127 - v128;
      let v130 = (v129 < 0i);
      if v130 {
        p6 = v130;
      } else {
        let v131 = i32(v118);
        let v132 = (v129 >= v131);
        p6 = v132;
      }
      if p6 {
        p21 = p2;
        p22 = p3;
        continue;
      }
      let v133 = u32(v129);
      let v134 = kp[1][0];
      let v135 = v133 % v134;
      let v136 = v133 / v134;
      let v137 = kp[1][1];
      let v138 = v136 % v137;
      let v139 = v136 / v137;
      p7 = 0u;
      p8 = 4u;
      p9 = 0u;
      loop {
        let v140 = (p7 < 4u);
        if !(v140) {
          break;
        }
        let v141 = kp[1][2];
        let v142 = (p7 < v141);
        if v142 {
          let v143 = kp[(p7 * 4u + 32u) >> 4u][((p7 * 4u + 32u) >> 2u) & 3u];
          let v144 = (v138 >= v143);
          p10 = v144;
        } else {
          p10 = v142;
        }
        if p10 {
          let v145 = kp[(p7 * 4u + 32u) >> 4u][((p7 * 4u + 32u) >> 2u) & 3u];
          let v146 = kp[(p7 * 4u + 48u) >> 4u][((p7 * 4u + 48u) >> 2u) & 3u];
          let v147 = v145 + v146;
          let v148 = (v138 < v147);
          p11 = v148;
        } else {
          p11 = p10;
        }
        if p11 {
          let v149 = kp[(p7 * 4u + 64u) >> 4u][((p7 * 4u + 64u) >> 2u) & 3u];
          let v150 = kp[(p7 * 4u + 48u) >> 4u][((p7 * 4u + 48u) >> 2u) & 3u];
          let v151 = v139 * v150;
          let v152 = kp[(p7 * 4u + 32u) >> 4u][((p7 * 4u + 32u) >> 2u) & 3u];
          let v153 = v138 - v152;
          let v154 = v151 + v153;
          let v155 = v154 * v134;
          let v156 = v149 + v155;
          let v157 = v156 + v135;
          p12 = p7;
          p13 = v157;
        } else {
          p12 = p8;
          p13 = p9;
        }
        continuing {
          let v158 = p7 + 1u;
          p7 = v158;
          p8 = p12;
          p9 = p13;
        }
      }
      let v159 = (p8 >= 4u);
      if v159 {
        p21 = p2;
        p22 = p3;
        continue;
      }
      loop {
        if v35 {
          p18 = 0u;
          break;
        }
        let v160 = (p8 == 0u);
        if v160 {
          loop {
            let v161 = (v34 == 4u);
            if v161 {
              let v162 = p9 * 4u;
              let v163 = v162 >> 2u;
              let v164 = K0[(v163 * 4u) >> 2u];
              p17 = v164;
              break;
            }
            let v165 = (v34 == 2u);
            if v165 {
              let v166 = p9 >> 1u;
              let v167 = v166 * 4u;
              let v168 = v167 >> 2u;
              let v169 = K0[(v168 * 4u) >> 2u];
              let v170 = p9 & 1u;
              let v171 = v170 * 16u;
              let v172 = v171 & 31u;
              let v173 = v169 >> v172;
              let v174 = v173 & 65535u;
              p17 = v174;
              break;
            }
            let v175 = p9 >> 2u;
            let v176 = v175 * 4u;
            let v177 = v176 >> 2u;
            let v178 = K0[(v177 * 4u) >> 2u];
            let v179 = p9 & 3u;
            let v180 = v179 * 8u;
            let v181 = v180 & 31u;
            let v182 = v178 >> v181;
            let v183 = v182 & 255u;
            p17 = v183;
            break;
          }
          p18 = p17;
          break;
        }
        let v184 = (p8 == 1u);
        if v184 {
          loop {
            let v185 = (v34 == 4u);
            if v185 {
              let v186 = p9 * 4u;
              let v187 = v186 >> 2u;
              let v188 = K1[(v187 * 4u) >> 2u];
              p16 = v188;
              break;
            }
            let v189 = (v34 == 2u);
            if v189 {
              let v190 = p9 >> 1u;
              let v191 = v190 * 4u;
              let v192 = v191 >> 2u;
              let v193 = K1[(v192 * 4u) >> 2u];
              let v194 = p9 & 1u;
              let v195 = v194 * 16u;
              let v196 = v195 & 31u;
              let v197 = v193 >> v196;
              let v198 = v197 & 65535u;
              p16 = v198;
              break;
            }
            let v199 = p9 >> 2u;
            let v200 = v199 * 4u;
            let v201 = v200 >> 2u;
            let v202 = K1[(v201 * 4u) >> 2u];
            let v203 = p9 & 3u;
            let v204 = v203 * 8u;
            let v205 = v204 & 31u;
            let v206 = v202 >> v205;
            let v207 = v206 & 255u;
            p16 = v207;
            break;
          }
          p18 = p16;
          break;
        }
        let v208 = (p8 == 2u);
        if v208 {
          loop {
            let v209 = (v34 == 4u);
            if v209 {
              let v210 = p9 * 4u;
              let v211 = v210 >> 2u;
              let v212 = K2[(v211 * 4u) >> 2u];
              p15 = v212;
              break;
            }
            let v213 = (v34 == 2u);
            if v213 {
              let v214 = p9 >> 1u;
              let v215 = v214 * 4u;
              let v216 = v215 >> 2u;
              let v217 = K2[(v216 * 4u) >> 2u];
              let v218 = p9 & 1u;
              let v219 = v218 * 16u;
              let v220 = v219 & 31u;
              let v221 = v217 >> v220;
              let v222 = v221 & 65535u;
              p15 = v222;
              break;
            }
            let v223 = p9 >> 2u;
            let v224 = v223 * 4u;
            let v225 = v224 >> 2u;
            let v226 = K2[(v225 * 4u) >> 2u];
            let v227 = p9 & 3u;
            let v228 = v227 * 8u;
            let v229 = v228 & 31u;
            let v230 = v226 >> v229;
            let v231 = v230 & 255u;
            p15 = v231;
            break;
          }
          p18 = p15;
          break;
        }
        loop {
          let v232 = (v34 == 4u);
          if v232 {
            let v233 = p9 * 4u;
            let v234 = v233 >> 2u;
            let v235 = K3[(v234 * 4u) >> 2u];
            p14 = v235;
            break;
          }
          let v236 = (v34 == 2u);
          if v236 {
            let v237 = p9 >> 1u;
            let v238 = v237 * 4u;
            let v239 = v238 >> 2u;
            let v240 = K3[(v239 * 4u) >> 2u];
            let v241 = p9 & 1u;
            let v242 = v241 * 16u;
            let v243 = v242 & 31u;
            let v244 = v240 >> v243;
            let v245 = v244 & 65535u;
            p14 = v245;
            break;
          }
          let v246 = p9 >> 2u;
          let v247 = v246 * 4u;
          let v248 = v247 >> 2u;
          let v249 = K3[(v248 * 4u) >> 2u];
          let v250 = p9 & 3u;
          let v251 = v250 * 8u;
          let v252 = v251 & 31u;
          let v253 = v249 >> v252;
          let v254 = v253 & 255u;
          p14 = v254;
          break;
        }
        p18 = p14;
        break;
      }
      if v121 {
        let v255 = v34 * 8u;
        let v256 = p4 * v255;
        let v257 = (v34 == 2u);
        if v257 {
          p19 = 65535u;
        } else {
          p19 = 255u;
        }
        let v258 = v256 & 31u;
        let v259 = p19 << v258;
        let v260 = ~v259;
        let v261 = p2 & v260;
        let v262 = p18 << v258;
        let v263 = v262 & v259;
        let v264 = v261 | v263;
        p20 = v264;
      } else {
        p20 = p18;
      }
      p21 = p20;
      p22 = true;
      continuing {
        v265 = p4 + 1u;
        p2 = p21;
        p3 = p22;
        p4 = v265;
      }
    }
    if p3 {
      p5 = p3;
    } else {
      p5 = v121;
    }
    if p5 {
      let v266 = v116 * 4u;
      let v267 = v266 >> 2u;
      KO[(v267 * 4u) >> 2u] = p2;
    }
    break;
  }
  return;
}
