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
  var v69: u32;
  var v143: u32;
  var v201: u32;
  let v25 = a_EWWhere_gid;
  let v26 = a_EWWhere_tid;
  loop {
    let v27 = wp[1][1];
    loop {
      let v28 = (v27 == 1u);
      if v28 {
        p1 = v28;
      } else {
        let v29 = (v27 == 2u);
        p1 = v29;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v30 = (v27 == 6u);
      if v30 {
        p2 = v30;
      } else {
        let v31 = (v27 == 7u);
        p2 = v31;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v32 = (v27 == 5u);
      if v32 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v33 = (p3 == 8u);
    if v33 {
      let v34 = wp[1][2];
      let v35 = v25[1];
      let v36 = v35 * v34;
      let v37 = v25[0];
      let v38 = v36 + v37;
      let v39 = v38 * 256u;
      let v40 = v26[0];
      let v41 = v39 + v40;
      let v42 = wp[0][0];
      let v43 = (v41 >= v42);
      if v43 {
        break;
      }
      let v44 = wp[0][1];
      let v45 = wp[0][2];
      let v46 = wp[0][3];
      p19 = v41;
      p20 = v44;
      p21 = v45;
      p22 = v46;
      p23 = 4i;
      loop {
        let v47 = (p23 >= 0i);
        if !(v47) {
          break;
        }
        let v48 = wp[((u32(p23)) * 4u + 32u) >> 4u][(((u32(p23)) * 4u + 32u) >> 2u) & 3u];
        let v49 = p19 % v48;
        let v50 = p19 / v48;
        let v51 = wp[((u32(p23)) * 4u + 52u) >> 4u][(((u32(p23)) * 4u + 52u) >> 2u) & 3u];
        let v52 = v49 * v51;
        let v53 = p20 + v52;
        let v54 = wp[((u32(p23)) * 4u + 72u) >> 4u][(((u32(p23)) * 4u + 72u) >> 2u) & 3u];
        let v55 = v49 * v54;
        let v56 = p21 + v55;
        let v57 = wp[((u32(p23)) * 4u + 92u) >> 4u][(((u32(p23)) * 4u + 92u) >> 2u) & 3u];
        let v58 = v49 * v57;
        let v59 = p22 + v58;
        continuing {
          let v60 = p23 - 1i;
          p19 = v50;
          p20 = v53;
          p21 = v56;
          p22 = v59;
          p23 = v60;
        }
      }
      loop {
        let v61 = p20 >> 2u;
        let v62 = v61 * 4u;
        let v63 = v62 >> 2u;
        let v64 = WC[(v63 * 4u) >> 2u];
        let v65 = p20 & 3u;
        let v66 = v65 * 8u;
        let v67 = v66 & 31u;
        let v68 = v64 >> v67;
        v69 = v68 & 255u;
        break;
      }
      let v70 = (v69 != 0u);
      let v71 = wp[1][0];
      let v72 = v71 + v41;
      if v70 {
        let v73 = p21 * 8u;
        let v74 = v73 >> 2u;
        let v75 = WA[(v74 * 4u) >> 2u];
        let v76 = v73 + 4u;
        let v77 = v76 >> 2u;
        let v78 = WA[(v77 * 4u) >> 2u];
        p24 = v75;
        p25 = v78;
      } else {
        let v79 = p22 * 8u;
        let v80 = v79 >> 2u;
        let v81 = WB[(v80 * 4u) >> 2u];
        let v82 = v79 + 4u;
        let v83 = v82 >> 2u;
        let v84 = WB[(v83 * 4u) >> 2u];
        p24 = v81;
        p25 = v84;
      }
      let v85 = v72 * 8u;
      let v86 = v85 >> 2u;
      WO[(v86 * 4u) >> 2u] = p24;
      let v87 = v85 + 4u;
      let v88 = v87 >> 2u;
      WO[(v88 * 4u) >> 2u] = p25;
      break;
    }
    let v89 = 4u / p3;
    let v90 = wp[1][2];
    let v91 = v25[1];
    let v92 = v91 * v90;
    let v93 = v25[0];
    let v94 = v92 + v93;
    let v95 = v94 * 256u;
    let v96 = v26[0];
    let v97 = v95 + v96;
    let v98 = wp[1][0];
    let v99 = v98 / v89;
    let v100 = v97 + v99;
    let v101 = v100 * v89;
    let v102 = wp[0][0];
    let v103 = v98 + v102;
    let v104 = (v101 >= v103);
    if v104 {
      break;
    }
    let v105 = (v89 > 1u);
    if v105 {
      let v106 = v100 * 4u;
      let v107 = v106 >> 2u;
      let v108 = WO[(v107 * 4u) >> 2u];
      p4 = v108;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v109 = (p6 < v89);
      if !(v109) {
        break;
      }
      let v110 = v101 + p6;
      let v111 = i32(v110);
      let v112 = i32(v98);
      let v113 = v111 - v112;
      let v114 = (v113 < 0i);
      if v114 {
        p7 = v114;
      } else {
        let v115 = i32(v102);
        let v116 = (v113 >= v115);
        p7 = v116;
      }
      if p7 {
        p18 = p5;
        continue;
      }
      let v117 = u32(v113);
      let v118 = wp[0][1];
      let v119 = wp[0][2];
      let v120 = wp[0][3];
      p8 = v117;
      p9 = v118;
      p10 = v119;
      p11 = v120;
      p12 = 4i;
      loop {
        let v121 = (p12 >= 0i);
        if !(v121) {
          break;
        }
        let v122 = wp[((u32(p12)) * 4u + 32u) >> 4u][(((u32(p12)) * 4u + 32u) >> 2u) & 3u];
        let v123 = p8 % v122;
        let v124 = p8 / v122;
        let v125 = wp[((u32(p12)) * 4u + 52u) >> 4u][(((u32(p12)) * 4u + 52u) >> 2u) & 3u];
        let v126 = v123 * v125;
        let v127 = p9 + v126;
        let v128 = wp[((u32(p12)) * 4u + 72u) >> 4u][(((u32(p12)) * 4u + 72u) >> 2u) & 3u];
        let v129 = v123 * v128;
        let v130 = p10 + v129;
        let v131 = wp[((u32(p12)) * 4u + 92u) >> 4u][(((u32(p12)) * 4u + 92u) >> 2u) & 3u];
        let v132 = v123 * v131;
        let v133 = p11 + v132;
        continuing {
          let v134 = p12 - 1i;
          p8 = v124;
          p9 = v127;
          p10 = v130;
          p11 = v133;
          p12 = v134;
        }
      }
      loop {
        let v135 = p9 >> 2u;
        let v136 = v135 * 4u;
        let v137 = v136 >> 2u;
        let v138 = WC[(v137 * 4u) >> 2u];
        let v139 = p9 & 3u;
        let v140 = v139 * 8u;
        let v141 = v140 & 31u;
        let v142 = v138 >> v141;
        v143 = v142 & 255u;
        break;
      }
      let v144 = (v143 != 0u);
      if v144 {
        loop {
          let v145 = (p3 == 4u);
          if v145 {
            let v146 = p10 * 4u;
            let v147 = v146 >> 2u;
            let v148 = WA[(v147 * 4u) >> 2u];
            p14 = v148;
            break;
          }
          let v149 = (p3 == 2u);
          if v149 {
            let v150 = p10 >> 1u;
            let v151 = v150 * 4u;
            let v152 = v151 >> 2u;
            let v153 = WA[(v152 * 4u) >> 2u];
            let v154 = p10 & 1u;
            let v155 = v154 * 16u;
            let v156 = v155 & 31u;
            let v157 = v153 >> v156;
            let v158 = v157 & 65535u;
            p14 = v158;
            break;
          }
          let v159 = p10 >> 2u;
          let v160 = v159 * 4u;
          let v161 = v160 >> 2u;
          let v162 = WA[(v161 * 4u) >> 2u];
          let v163 = p10 & 3u;
          let v164 = v163 * 8u;
          let v165 = v164 & 31u;
          let v166 = v162 >> v165;
          let v167 = v166 & 255u;
          p14 = v167;
          break;
        }
        p15 = p14;
      } else {
        loop {
          let v168 = (p3 == 4u);
          if v168 {
            let v169 = p11 * 4u;
            let v170 = v169 >> 2u;
            let v171 = WB[(v170 * 4u) >> 2u];
            p13 = v171;
            break;
          }
          let v172 = (p3 == 2u);
          if v172 {
            let v173 = p11 >> 1u;
            let v174 = v173 * 4u;
            let v175 = v174 >> 2u;
            let v176 = WB[(v175 * 4u) >> 2u];
            let v177 = p11 & 1u;
            let v178 = v177 * 16u;
            let v179 = v178 & 31u;
            let v180 = v176 >> v179;
            let v181 = v180 & 65535u;
            p13 = v181;
            break;
          }
          let v182 = p11 >> 2u;
          let v183 = v182 * 4u;
          let v184 = v183 >> 2u;
          let v185 = WB[(v184 * 4u) >> 2u];
          let v186 = p11 & 3u;
          let v187 = v186 * 8u;
          let v188 = v187 & 31u;
          let v189 = v185 >> v188;
          let v190 = v189 & 255u;
          p13 = v190;
          break;
        }
        p15 = p13;
      }
      if v105 {
        let v191 = p3 * 8u;
        let v192 = p6 * v191;
        let v193 = (p3 == 2u);
        if v193 {
          p16 = 65535u;
        } else {
          p16 = 255u;
        }
        let v194 = v192 & 31u;
        let v195 = p16 << v194;
        let v196 = ~v195;
        let v197 = p5 & v196;
        let v198 = p15 << v194;
        let v199 = v198 & v195;
        let v200 = v197 | v199;
        p17 = v200;
      } else {
        p17 = p15;
      }
      p18 = p17;
      continuing {
        v201 = p6 + 1u;
        p5 = p18;
        p6 = v201;
      }
    }
    let v202 = v100 * 4u;
    let v203 = v202 >> 2u;
    WO[(v203 * 4u) >> 2u] = p5;
    break;
  }
  return;
}
