@group(0) @binding(4) var<uniform> dq: array<vec4<u32>, 3>;
@group(0) @binding(0) var<storage, read_write> DX: array<u32>;
@group(0) @binding(1) var<storage, read_write> DS: array<u32>;
@group(0) @binding(2) var<storage, read_write> DZ: array<u32>;
@group(0) @binding(3) var<storage, read_write> DO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn QtDequant(@builtin(workgroup_id) a_QtDequant_gid: vec3<u32>, @builtin(local_invocation_id) a_QtDequant_tid: vec3<u32>) {
  var p1: bool;
  var p2: bool;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: bool;
  var p8: u32;
  var p9: i32;
  var p10: i32;
  var p11: i32;
  var p12: bool;
  var p13: u32;
  var p14: bool;
  var p15: bool;
  var p16: u32;
  var p17: bool;
  var p18: bool;
  var p19: u32;
  var p20: u32;
  var p21: u32;
  var p22: u32;
  var p23: u32;
  var p24: u32;
  var v35: bool;
  var v85: u32;
  var v107: u32;
  var v187: u32;
  let v24 = a_QtDequant_gid;
  let v25 = a_QtDequant_tid;
  loop {
    let v26 = dq[0][3];
    let v27 = v24[1];
    let v28 = v27 * v26;
    let v29 = v24[0];
    let v30 = v28 + v29;
    let v31 = v30 * 256u;
    let v32 = v25[0];
    let v33 = v31 + v32;
    let v34 = dq[0][2];
    loop {
      v35 = (v34 == 1u);
      if v35 {
        p1 = v35;
      } else {
        let v36 = (v34 == 2u);
        p1 = v36;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v37 = (v34 == 6u);
      if v37 {
        p2 = v37;
      } else {
        let v38 = (v34 == 7u);
        p2 = v38;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v39 = (v34 == 5u);
      if v39 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v40 = 4u / p3;
    let v41 = dq[2][1];
    let v42 = v41 / v40;
    let v43 = v33 + v42;
    let v44 = v43 * v40;
    let v45 = dq[0][0];
    let v46 = v41 + v45;
    let v47 = (v44 >= v46);
    if v47 {
      break;
    }
    let v48 = (v40 > 1u);
    if v48 {
      let v49 = v43 * 4u;
      let v50 = v49 >> 2u;
      let v51 = DO[(v50 * 4u) >> 2u];
      p4 = v51;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v52 = (p6 < v40);
      if !(v52) {
        break;
      }
      let v53 = v44 + p6;
      let v54 = i32(v53);
      let v55 = i32(v41);
      let v56 = v54 - v55;
      let v57 = (v56 < 0i);
      if v57 {
        p7 = v57;
      } else {
        let v58 = i32(v45);
        let v59 = (v56 >= v58);
        p7 = v59;
      }
      if p7 {
        p24 = p5;
        continue;
      }
      let v60 = u32(v56);
      let v61 = dq[1][2];
      let v62 = (v61 != 0u);
      if v62 {
        let v63 = dq[1][0];
        let v64 = v60 / v63;
        let v65 = dq[1][1];
        let v66 = v64 % v65;
        p8 = v66;
      } else {
        p8 = 0u;
      }
      let v67 = dq[1][3];
      let v68 = (v67 != 0u);
      if v68 {
        let v69 = dq[0][1];
        let v70 = dq[2][3];
        let v71 = v70 + p8;
        loop {
          let v72 = (v69 == 3u);
          if v72 {
            let v73 = v71 * 4u;
            let v74 = v73 >> 2u;
            let v75 = DZ[(v74 * 4u) >> 2u];
            let v76 = i32(v75);
            p9 = v76;
            break;
          }
          loop {
            let v77 = v71 >> 2u;
            let v78 = v77 * 4u;
            let v79 = v78 >> 2u;
            let v80 = DZ[(v79 * 4u) >> 2u];
            let v81 = v71 & 3u;
            let v82 = v81 * 8u;
            let v83 = v82 & 31u;
            let v84 = v80 >> v83;
            v85 = v84 & 255u;
            break;
          }
          let v86 = (v69 == 7u);
          if v86 {
            let v87 = v85 << 24u;
            let v88 = i32(v87);
            let v89 = v88 >> (u32(24i));
            p9 = v89;
            break;
          }
          let v90 = i32(v85);
          p9 = v90;
          break;
        }
        p10 = p9;
      } else {
        p10 = 0i;
      }
      let v91 = dq[0][1];
      let v92 = dq[2][0];
      let v93 = v92 + v60;
      loop {
        let v94 = (v91 == 3u);
        if v94 {
          let v95 = v93 * 4u;
          let v96 = v95 >> 2u;
          let v97 = DX[(v96 * 4u) >> 2u];
          let v98 = i32(v97);
          p11 = v98;
          break;
        }
        loop {
          let v99 = v93 >> 2u;
          let v100 = v99 * 4u;
          let v101 = v100 >> 2u;
          let v102 = DX[(v101 * 4u) >> 2u];
          let v103 = v93 & 3u;
          let v104 = v103 * 8u;
          let v105 = v104 & 31u;
          let v106 = v102 >> v105;
          v107 = v106 & 255u;
          break;
        }
        let v108 = (v91 == 7u);
        if v108 {
          let v109 = v107 << 24u;
          let v110 = i32(v109);
          let v111 = v110 >> (u32(24i));
          p11 = v111;
          break;
        }
        let v112 = i32(v107);
        p11 = v112;
        break;
      }
      let v113 = dq[2][2];
      let v114 = v113 + p8;
      let v115 = v114 * 4u;
      let v116 = v115 >> 2u;
      let v117 = DS[(v116 * 4u) >> 2u];
      let v118 = bitcast<f32>(v117);
      let v119 = p11 - p10;
      let v120 = f32(v119);
      let v121 = v120 * v118;
      loop {
        if v35 {
          loop {
            let v122 = bitcast<u32>(v121);
            let v123 = v122 >> 16u;
            let v124 = v123 & 32768u;
            let v125 = v122 & 2147483647u;
            let v126 = (v125 > 2139095040u);
            if v126 {
              let v127 = v124 | 32256u;
              p20 = v127;
              break;
            }
            let v128 = (v125 >= 1199566848u);
            if v128 {
              let v129 = v124 | 31744u;
              p20 = v129;
              break;
            }
            let v130 = (v125 < 855638017u);
            if v130 {
              p20 = v124;
              break;
            }
            let v131 = v125 >> 23u;
            let v132 = (v131 < 113u);
            if v132 {
              let v133 = v125 & 8388607u;
              let v134 = v133 | 8388608u;
              let v135 = 126u - v131;
              let v136 = v135 & 31u;
              let v137 = v134 >> v136;
              let v138 = 1u << v136;
              let v139 = v138 - 1u;
              let v140 = v134 & v139;
              let v141 = v135 - 1u;
              let v142 = v141 & 31u;
              let v143 = 1u << v142;
              let v144 = (v140 > v143);
              if v144 {
                p18 = v144;
              } else {
                let v145 = (v140 == v143);
                if v145 {
                  let v146 = v137 & 1u;
                  let v147 = (v146 != 0u);
                  p17 = v147;
                } else {
                  p17 = v145;
                }
                p18 = p17;
              }
              if p18 {
                let v148 = v137 + 1u;
                p19 = v148;
              } else {
                p19 = v137;
              }
              let v149 = v124 | p19;
              p20 = v149;
              break;
            }
            let v150 = v125 & 8388607u;
            let v151 = v131 - 112u;
            let v152 = v151 << 10u;
            let v153 = v150 >> 13u;
            let v154 = v152 | v153;
            let v155 = v150 & 8191u;
            let v156 = (v155 > 4096u);
            if v156 {
              p15 = v156;
            } else {
              let v157 = (v155 == 4096u);
              if v157 {
                let v158 = v154 & 1u;
                let v159 = (v158 != 0u);
                p14 = v159;
              } else {
                p14 = v157;
              }
              p15 = p14;
            }
            if p15 {
              let v160 = v154 + 1u;
              p16 = v160;
            } else {
              p16 = v154;
            }
            let v161 = v124 | p16;
            p20 = v161;
            break;
          }
          p21 = p20;
          break;
        }
        let v162 = (v34 == 2u);
        if v162 {
          loop {
            let v163 = bitcast<u32>(v121);
            let v164 = v163 & 2139095040u;
            let v165 = (v164 == 2139095040u);
            if v165 {
              let v166 = v163 & 8388607u;
              let v167 = (v166 != 0u);
              p12 = v167;
            } else {
              p12 = v165;
            }
            if p12 {
              let v168 = v163 >> 16u;
              let v169 = v168 | 64u;
              let v170 = v169 & 65535u;
              p13 = v170;
              break;
            }
            let v171 = v163 + 32767u;
            let v172 = v163 >> 16u;
            let v173 = v172 & 1u;
            let v174 = v171 + v173;
            let v175 = v174 >> 16u;
            p13 = v175;
            break;
          }
          p21 = p13;
          break;
        }
        let v176 = bitcast<u32>(v121);
        p21 = v176;
        break;
      }
      if v48 {
        let v177 = p3 * 8u;
        let v178 = p6 * v177;
        let v179 = (p3 == 2u);
        if v179 {
          p22 = 65535u;
        } else {
          p22 = 255u;
        }
        let v180 = v178 & 31u;
        let v181 = p22 << v180;
        let v182 = ~v181;
        let v183 = p5 & v182;
        let v184 = p21 << v180;
        let v185 = v184 & v181;
        let v186 = v183 | v185;
        p23 = v186;
      } else {
        p23 = p21;
      }
      p24 = p23;
      continuing {
        v187 = p6 + 1u;
        p5 = p24;
        p6 = v187;
      }
    }
    let v188 = v43 * 4u;
    let v189 = v188 >> 2u;
    DO[(v189 * 4u) >> 2u] = p5;
    break;
  }
  return;
}
