@group(0) @binding(5) var<uniform> ip: array<vec4<u32>, 7>;
@group(0) @binding(0) var<storage, read_write> IX: array<u32>;
@group(0) @binding(1) var<storage, read_write> IW: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;
@group(0) @binding(3) var<storage, read_write> IXZ: array<u32>;
@group(0) @binding(4) var<storage, read_write> IWZ: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn CiDirect(@builtin(workgroup_id) a_CiDirect_gid: vec3<u32>, @builtin(local_invocation_id) a_CiDirect_tid: vec3<u32>) {
  var p1: i32;
  var p2: i32;
  var p3: u32;
  var p4: i32;
  var p5: i32;
  var p6: i32;
  var p7: u32;
  var p8: i32;
  var p9: u32;
  var p10: bool;
  var p11: i32;
  var p12: u32;
  var p13: bool;
  var p14: i32;
  var p15: i32;
  var p16: i32;
  var p17: i32;
  var v51: u32;
  var v73: u32;
  var v143: u32;
  var v162: u32;
  var v171: u32;
  var v172: u32;
  let v17 = a_CiDirect_gid;
  let v18 = a_CiDirect_tid;
  loop {
    let v19 = ip[0][3];
    let v20 = v17[1];
    let v21 = v20 * v19;
    let v22 = v17[0];
    let v23 = v21 + v22;
    let v24 = v23 * 256u;
    let v25 = v18[0];
    let v26 = v24 + v25;
    let v27 = ip[0][0];
    let v28 = (v26 >= v27);
    if v28 {
      break;
    }
    let v29 = ip[4][2];
    let v30 = v26 % v29;
    let v31 = v26 / v29;
    let v32 = ip[4][1];
    let v33 = v31 % v32;
    let v34 = v31 / v32;
    let v35 = ip[1][3];
    let v36 = v34 % v35;
    let v37 = v34 / v35;
    let v38 = ip[4][3];
    let v39 = v38 & 1u;
    let v40 = (v39 != 0u);
    if v40 {
      let v41 = ip[0][1];
      let v42 = ip[5][3];
      loop {
        loop {
          let v43 = v42 >> 2u;
          let v44 = v43 * 4u;
          let v45 = v44 >> 2u;
          let v46 = IXZ[(v45 * 4u) >> 2u];
          let v47 = v42 & 3u;
          let v48 = v47 * 8u;
          let v49 = v48 & 31u;
          let v50 = v46 >> v49;
          v51 = v50 & 255u;
          break;
        }
        let v52 = (v41 == 7u);
        if v52 {
          let v53 = v51 << 24u;
          let v54 = i32(v53);
          let v55 = v54 >> (u32(24i));
          p1 = v55;
          break;
        }
        let v56 = i32(v51);
        p1 = v56;
        break;
      }
      p2 = p1;
    } else {
      p2 = 0i;
    }
    let v57 = v38 & 2u;
    let v58 = (v57 != 0u);
    if v58 {
      let v59 = ip[0][2];
      let v60 = v38 & 4u;
      let v61 = (v60 != 0u);
      if v61 {
        let v62 = ip[6][0];
        let v63 = v62 + v36;
        p3 = v63;
      } else {
        let v64 = ip[6][0];
        p3 = v64;
      }
      loop {
        loop {
          let v65 = p3 >> 2u;
          let v66 = v65 * 4u;
          let v67 = v66 >> 2u;
          let v68 = IWZ[(v67 * 4u) >> 2u];
          let v69 = p3 & 3u;
          let v70 = v69 * 8u;
          let v71 = v70 & 31u;
          let v72 = v68 >> v71;
          v73 = v72 & 255u;
          break;
        }
        let v74 = (v59 == 7u);
        if v74 {
          let v75 = v73 << 24u;
          let v76 = i32(v75);
          let v77 = v76 >> (u32(24i));
          p4 = v77;
          break;
        }
        let v78 = i32(v73);
        p4 = v78;
        break;
      }
      p5 = p4;
    } else {
      p5 = 0i;
    }
    let v79 = ip[1][0];
    let v80 = ip[4][0];
    let v81 = v79 / v80;
    let v82 = v35 / v80;
    let v83 = v36 / v82;
    p6 = 0i;
    p7 = 0u;
    loop {
      let v84 = (p7 < v81);
      if !(v84) {
        break;
      }
      let v85 = ip[5][0];
      let v86 = v37 * v79;
      let v87 = v83 * v81;
      let v88 = v86 + v87;
      let v89 = v88 + p7;
      let v90 = ip[1][1];
      let v91 = v89 * v90;
      let v92 = ip[1][2];
      let v93 = v91 * v92;
      let v94 = v85 + v93;
      let v95 = ip[5][1];
      let v96 = v36 * v81;
      let v97 = v96 + p7;
      let v98 = ip[2][0];
      let v99 = v97 * v98;
      let v100 = ip[2][1];
      let v101 = v99 * v100;
      let v102 = v95 + v101;
      p8 = p6;
      p9 = 0u;
      loop {
        let v103 = (p9 < v98);
        if !(v103) {
          break;
        }
        let v104 = ip[2][2];
        let v105 = v33 * v104;
        let v106 = ip[3][0];
        let v107 = p9 * v106;
        let v108 = v105 + v107;
        let v109 = i32(v108);
        let v110 = ip[3][2];
        let v111 = i32(v110);
        let v112 = v109 - v111;
        let v113 = (v112 < 0i);
        if v113 {
          p10 = v113;
        } else {
          let v114 = i32(v90);
          let v115 = (v112 >= v114);
          p10 = v115;
        }
        if p10 {
          p17 = p8;
          continue;
        }
        p11 = p8;
        p12 = 0u;
        loop {
          let v116 = (p12 < v100);
          if !(v116) {
            break;
          }
          let v117 = ip[2][3];
          let v118 = v30 * v117;
          let v119 = ip[3][1];
          let v120 = p12 * v119;
          let v121 = v118 + v120;
          let v122 = i32(v121);
          let v123 = ip[3][3];
          let v124 = i32(v123);
          let v125 = v122 - v124;
          let v126 = (v125 < 0i);
          if v126 {
            p13 = v126;
          } else {
            let v127 = i32(v92);
            let v128 = (v125 >= v127);
            p13 = v128;
          }
          if p13 {
            p16 = p11;
            continue;
          }
          let v129 = ip[0][1];
          let v130 = u32(v112);
          let v131 = v130 * v92;
          let v132 = v94 + v131;
          let v133 = u32(v125);
          let v134 = v132 + v133;
          loop {
            loop {
              let v135 = v134 >> 2u;
              let v136 = v135 * 4u;
              let v137 = v136 >> 2u;
              let v138 = IX[(v137 * 4u) >> 2u];
              let v139 = v134 & 3u;
              let v140 = v139 * 8u;
              let v141 = v140 & 31u;
              let v142 = v138 >> v141;
              v143 = v142 & 255u;
              break;
            }
            let v144 = (v129 == 7u);
            if v144 {
              let v145 = v143 << 24u;
              let v146 = i32(v145);
              let v147 = v146 >> (u32(24i));
              p14 = v147;
              break;
            }
            let v148 = i32(v143);
            p14 = v148;
            break;
          }
          let v149 = p14 - p2;
          let v150 = ip[0][2];
          let v151 = p9 * v100;
          let v152 = v102 + v151;
          let v153 = v152 + p12;
          loop {
            loop {
              let v154 = v153 >> 2u;
              let v155 = v154 * 4u;
              let v156 = v155 >> 2u;
              let v157 = IW[(v156 * 4u) >> 2u];
              let v158 = v153 & 3u;
              let v159 = v158 * 8u;
              let v160 = v159 & 31u;
              let v161 = v157 >> v160;
              v162 = v161 & 255u;
              break;
            }
            let v163 = (v150 == 7u);
            if v163 {
              let v164 = v162 << 24u;
              let v165 = i32(v164);
              let v166 = v165 >> (u32(24i));
              p15 = v166;
              break;
            }
            let v167 = i32(v162);
            p15 = v167;
            break;
          }
          let v168 = p15 - p5;
          let v169 = v149 * v168;
          let v170 = p11 + v169;
          p16 = v170;
          continuing {
            v171 = p12 + 1u;
            p11 = p16;
            p12 = v171;
          }
        }
        p17 = p11;
        continuing {
          v172 = p9 + 1u;
          p8 = p17;
          p9 = v172;
        }
      }
      continuing {
        let v173 = p7 + 1u;
        p6 = p8;
        p7 = v173;
      }
    }
    let v174 = ip[5][2];
    let v175 = v174 + v26;
    let v176 = v175 * 4u;
    let v177 = v176 >> 2u;
    let v178 = u32(p6);
    IO[(v177 * 4u) >> 2u] = v178;
    break;
  }
  return;
}
