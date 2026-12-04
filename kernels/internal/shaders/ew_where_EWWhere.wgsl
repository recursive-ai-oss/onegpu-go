var<private> kErfInv: array<f32, 80>;
@group(0) @binding(4) var<uniform> wp: array<vec4<u32>, 7>;
@group(0) @binding(0) var<storage, read_write> WC: array<u32>;
@group(0) @binding(1) var<storage, read_write> WA: array<u32>;
@group(0) @binding(2) var<storage, read_write> WB: array<u32>;
@group(0) @binding(3) var<storage, read_write> WO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn EWWhere(@builtin(workgroup_id) a_EWWhere_gid: vec3<u32>, @builtin(local_invocation_id) a_EWWhere_tid: vec3<u32>) {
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
  var p11: u32;
  var p12: i32;
  var p13: u32;
  var p14: u32;
  var p15: u32;
  var p16: u32;
  var p17: u32;
  var p18: u32;
  var p19: u32;
  var p20: u32;
  var p21: u32;
  var p22: u32;
  var p23: i32;
  var p24: u32;
  var p25: u32;
  var v70: u32;
  var v144: u32;
  var v202: u32;
  let v25 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v25;
  let v26 = a_EWWhere_gid;
  let v27 = a_EWWhere_tid;
  loop {
    let v28 = wp[1][1];
    loop {
      let v29 = (v28 == 1u);
      if v29 {
        p1 = v29;
      } else {
        let v30 = (v28 == 2u);
        p1 = v30;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v31 = (v28 == 6u);
      if v31 {
        p2 = v31;
      } else {
        let v32 = (v28 == 7u);
        p2 = v32;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v33 = (v28 == 5u);
      if v33 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v34 = (p3 == 8u);
    if v34 {
      let v35 = wp[1][2];
      let v36 = v26[1];
      let v37 = v36 * v35;
      let v38 = v26[0];
      let v39 = v37 + v38;
      let v40 = v39 * 256u;
      let v41 = v27[0];
      let v42 = v40 + v41;
      let v43 = wp[0][0];
      let v44 = (v42 >= v43);
      if v44 {
        break;
      }
      let v45 = wp[0][1];
      let v46 = wp[0][2];
      let v47 = wp[0][3];
      p19 = v42;
      p20 = v45;
      p21 = v46;
      p22 = v47;
      p23 = 4i;
      loop {
        let v48 = (p23 >= 0i);
        if !(v48) {
          break;
        }
        let v49 = wp[((u32(p23)) * 4u + 32u) >> 4u][(((u32(p23)) * 4u + 32u) >> 2u) & 3u];
        let v50 = p19 % v49;
        let v51 = p19 / v49;
        let v52 = wp[((u32(p23)) * 4u + 52u) >> 4u][(((u32(p23)) * 4u + 52u) >> 2u) & 3u];
        let v53 = v50 * v52;
        let v54 = p20 + v53;
        let v55 = wp[((u32(p23)) * 4u + 72u) >> 4u][(((u32(p23)) * 4u + 72u) >> 2u) & 3u];
        let v56 = v50 * v55;
        let v57 = p21 + v56;
        let v58 = wp[((u32(p23)) * 4u + 92u) >> 4u][(((u32(p23)) * 4u + 92u) >> 2u) & 3u];
        let v59 = v50 * v58;
        let v60 = p22 + v59;
        continuing {
          let v61 = p23 - 1i;
          p19 = v51;
          p20 = v54;
          p21 = v57;
          p22 = v60;
          p23 = v61;
        }
      }
      loop {
        let v62 = p20 >> 2u;
        let v63 = v62 * 4u;
        let v64 = v63 >> 2u;
        let v65 = WC[(v64 * 4u) >> 2u];
        let v66 = p20 & 3u;
        let v67 = v66 * 8u;
        let v68 = v67 & 31u;
        let v69 = v65 >> v68;
        v70 = v69 & 255u;
        break;
      }
      let v71 = (v70 != 0u);
      let v72 = wp[1][0];
      let v73 = v72 + v42;
      if v71 {
        let v74 = p21 * 8u;
        let v75 = v74 >> 2u;
        let v76 = WA[(v75 * 4u) >> 2u];
        let v77 = v74 + 4u;
        let v78 = v77 >> 2u;
        let v79 = WA[(v78 * 4u) >> 2u];
        p24 = v76;
        p25 = v79;
      } else {
        let v80 = p22 * 8u;
        let v81 = v80 >> 2u;
        let v82 = WB[(v81 * 4u) >> 2u];
        let v83 = v80 + 4u;
        let v84 = v83 >> 2u;
        let v85 = WB[(v84 * 4u) >> 2u];
        p24 = v82;
        p25 = v85;
      }
      let v86 = v73 * 8u;
      let v87 = v86 >> 2u;
      WO[(v87 * 4u) >> 2u] = p24;
      let v88 = v86 + 4u;
      let v89 = v88 >> 2u;
      WO[(v89 * 4u) >> 2u] = p25;
      break;
    }
    let v90 = 4u / p3;
    let v91 = wp[1][2];
    let v92 = v26[1];
    let v93 = v92 * v91;
    let v94 = v26[0];
    let v95 = v93 + v94;
    let v96 = v95 * 256u;
    let v97 = v27[0];
    let v98 = v96 + v97;
    let v99 = wp[1][0];
    let v100 = v99 / v90;
    let v101 = v98 + v100;
    let v102 = v101 * v90;
    let v103 = wp[0][0];
    let v104 = v99 + v103;
    let v105 = (v102 >= v104);
    if v105 {
      break;
    }
    let v106 = (v90 > 1u);
    if v106 {
      let v107 = v101 * 4u;
      let v108 = v107 >> 2u;
      let v109 = WO[(v108 * 4u) >> 2u];
      p4 = v109;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v110 = (p6 < v90);
      if !(v110) {
        break;
      }
      let v111 = v102 + p6;
      let v112 = i32(v111);
      let v113 = i32(v99);
      let v114 = v112 - v113;
      let v115 = (v114 < 0i);
      if v115 {
        p7 = v115;
      } else {
        let v116 = i32(v103);
        let v117 = (v114 >= v116);
        p7 = v117;
      }
      if p7 {
        p18 = p5;
        continue;
      }
      let v118 = u32(v114);
      let v119 = wp[0][1];
      let v120 = wp[0][2];
      let v121 = wp[0][3];
      p8 = v118;
      p9 = v119;
      p10 = v120;
      p11 = v121;
      p12 = 4i;
      loop {
        let v122 = (p12 >= 0i);
        if !(v122) {
          break;
        }
        let v123 = wp[((u32(p12)) * 4u + 32u) >> 4u][(((u32(p12)) * 4u + 32u) >> 2u) & 3u];
        let v124 = p8 % v123;
        let v125 = p8 / v123;
        let v126 = wp[((u32(p12)) * 4u + 52u) >> 4u][(((u32(p12)) * 4u + 52u) >> 2u) & 3u];
        let v127 = v124 * v126;
        let v128 = p9 + v127;
        let v129 = wp[((u32(p12)) * 4u + 72u) >> 4u][(((u32(p12)) * 4u + 72u) >> 2u) & 3u];
        let v130 = v124 * v129;
        let v131 = p10 + v130;
        let v132 = wp[((u32(p12)) * 4u + 92u) >> 4u][(((u32(p12)) * 4u + 92u) >> 2u) & 3u];
        let v133 = v124 * v132;
        let v134 = p11 + v133;
        continuing {
          let v135 = p12 - 1i;
          p8 = v125;
          p9 = v128;
          p10 = v131;
          p11 = v134;
          p12 = v135;
        }
      }
      loop {
        let v136 = p9 >> 2u;
        let v137 = v136 * 4u;
        let v138 = v137 >> 2u;
        let v139 = WC[(v138 * 4u) >> 2u];
        let v140 = p9 & 3u;
        let v141 = v140 * 8u;
        let v142 = v141 & 31u;
        let v143 = v139 >> v142;
        v144 = v143 & 255u;
        break;
      }
      let v145 = (v144 != 0u);
      if v145 {
        loop {
          let v146 = (p3 == 4u);
          if v146 {
            let v147 = p10 * 4u;
            let v148 = v147 >> 2u;
            let v149 = WA[(v148 * 4u) >> 2u];
            p14 = v149;
            break;
          }
          let v150 = (p3 == 2u);
          if v150 {
            let v151 = p10 >> 1u;
            let v152 = v151 * 4u;
            let v153 = v152 >> 2u;
            let v154 = WA[(v153 * 4u) >> 2u];
            let v155 = p10 & 1u;
            let v156 = v155 * 16u;
            let v157 = v156 & 31u;
            let v158 = v154 >> v157;
            let v159 = v158 & 65535u;
            p14 = v159;
            break;
          }
          let v160 = p10 >> 2u;
          let v161 = v160 * 4u;
          let v162 = v161 >> 2u;
          let v163 = WA[(v162 * 4u) >> 2u];
          let v164 = p10 & 3u;
          let v165 = v164 * 8u;
          let v166 = v165 & 31u;
          let v167 = v163 >> v166;
          let v168 = v167 & 255u;
          p14 = v168;
          break;
        }
        p15 = p14;
      } else {
        loop {
          let v169 = (p3 == 4u);
          if v169 {
            let v170 = p11 * 4u;
            let v171 = v170 >> 2u;
            let v172 = WB[(v171 * 4u) >> 2u];
            p13 = v172;
            break;
          }
          let v173 = (p3 == 2u);
          if v173 {
            let v174 = p11 >> 1u;
            let v175 = v174 * 4u;
            let v176 = v175 >> 2u;
            let v177 = WB[(v176 * 4u) >> 2u];
            let v178 = p11 & 1u;
            let v179 = v178 * 16u;
            let v180 = v179 & 31u;
            let v181 = v177 >> v180;
            let v182 = v181 & 65535u;
            p13 = v182;
            break;
          }
          let v183 = p11 >> 2u;
          let v184 = v183 * 4u;
          let v185 = v184 >> 2u;
          let v186 = WB[(v185 * 4u) >> 2u];
          let v187 = p11 & 3u;
          let v188 = v187 * 8u;
          let v189 = v188 & 31u;
          let v190 = v186 >> v189;
          let v191 = v190 & 255u;
          p13 = v191;
          break;
        }
        p15 = p13;
      }
      if v106 {
        let v192 = p3 * 8u;
        let v193 = p6 * v192;
        let v194 = (p3 == 2u);
        if v194 {
          p16 = 65535u;
        } else {
          p16 = 255u;
        }
        let v195 = v193 & 31u;
        let v196 = p16 << v195;
        let v197 = ~v196;
        let v198 = p5 & v197;
        let v199 = p15 << v195;
        let v200 = v199 & v196;
        let v201 = v198 | v200;
        p17 = v201;
      } else {
        p17 = p15;
      }
      p18 = p17;
      continuing {
        v202 = p6 + 1u;
        p5 = p18;
        p6 = v202;
      }
    }
    let v203 = v101 * 4u;
    let v204 = v203 >> 2u;
    WO[(v204 * 4u) >> 2u] = p5;
    break;
  }
  return;
}
