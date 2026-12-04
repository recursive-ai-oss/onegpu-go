@group(0) @binding(3) var<uniform> cp: array<vec4<u32>, 7>;
@group(0) @binding(0) var<storage, read_write> CA: array<u32>;
@group(0) @binding(1) var<storage, read_write> CB: array<u32>;
@group(0) @binding(2) var<storage, read_write> CO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn EWCompare(@builtin(workgroup_id) a_EWCompare_gid: vec3<u32>, @builtin(local_invocation_id) a_EWCompare_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: i32;
  var p8: bool;
  var p9: bool;
  var p10: u32;
  var p11: u32;
  var p12: f32;
  var p13: f32;
  var p14: bool;
  var p15: bool;
  var p16: u32;
  var p17: u32;
  var p18: f32;
  var p19: f32;
  var p20: bool;
  var p21: bool;
  var p22: bool;
  var p23: bool;
  var p24: bool;
  var p25: u32;
  var p26: u32;
  var v68: bool;
  var v205: u32;
  let v26 = a_EWCompare_gid;
  let v27 = a_EWCompare_tid;
  loop {
    let v28 = cp[1][2];
    let v29 = v26[1];
    let v30 = v29 * v28;
    let v31 = v26[0];
    let v32 = v30 + v31;
    let v33 = v32 * 256u;
    let v34 = v27[0];
    let v35 = v33 + v34;
    let v36 = cp[0][3];
    let v37 = v36 / 4u;
    let v38 = v35 + v37;
    let v39 = v38 * 4u;
    let v40 = cp[0][0];
    let v41 = v36 + v40;
    let v42 = (v39 >= v41);
    if v42 {
      break;
    }
    let v43 = v39 >> 2u;
    let v44 = CO[(v43 * 4u) >> 2u];
    p1 = v44;
    p2 = 0u;
    loop {
      let v45 = (p2 < 4u);
      if !(v45) {
        break;
      }
      let v46 = v39 + p2;
      let v47 = i32(v46);
      let v48 = i32(v36);
      let v49 = v47 - v48;
      let v50 = (v49 < 0i);
      if v50 {
        p3 = v50;
      } else {
        let v51 = i32(v40);
        let v52 = (v49 >= v51);
        p3 = v52;
      }
      if p3 {
        p26 = p1;
        continue;
      }
      let v53 = u32(v49);
      let v54 = cp[0][1];
      let v55 = cp[0][2];
      p4 = v53;
      p5 = v54;
      p6 = v55;
      p7 = 5i;
      loop {
        let v56 = (p7 >= 0i);
        if !(v56) {
          break;
        }
        let v57 = cp[((u32(p7)) * 4u + 32u) >> 4u][(((u32(p7)) * 4u + 32u) >> 2u) & 3u];
        let v58 = p4 % v57;
        let v59 = p4 / v57;
        let v60 = cp[((u32(p7)) * 4u + 56u) >> 4u][(((u32(p7)) * 4u + 56u) >> 2u) & 3u];
        let v61 = v58 * v60;
        let v62 = p5 + v61;
        let v63 = cp[((u32(p7)) * 4u + 80u) >> 4u][(((u32(p7)) * 4u + 80u) >> 2u) & 3u];
        let v64 = v58 * v63;
        let v65 = p6 + v64;
        continuing {
          let v66 = p7 - 1i;
          p4 = v59;
          p5 = v62;
          p6 = v65;
          p7 = v66;
        }
      }
      let v67 = cp[1][1];
      loop {
        v68 = (v67 == 1u);
        if v68 {
          p8 = v68;
        } else {
          let v69 = (v67 == 2u);
          p8 = v69;
        }
        if p8 {
          p10 = 2u;
          break;
        }
        let v70 = (v67 == 6u);
        if v70 {
          p9 = v70;
        } else {
          let v71 = (v67 == 7u);
          p9 = v71;
        }
        if p9 {
          p10 = 1u;
          break;
        }
        let v72 = (v67 == 5u);
        if v72 {
          p10 = 8u;
          break;
        }
        p10 = 4u;
        break;
      }
      loop {
        let v73 = (p10 == 4u);
        if v73 {
          let v74 = p5 * 4u;
          let v75 = v74 >> 2u;
          let v76 = CA[(v75 * 4u) >> 2u];
          p11 = v76;
          break;
        }
        let v77 = (p10 == 2u);
        if v77 {
          let v78 = p5 >> 1u;
          let v79 = v78 * 4u;
          let v80 = v79 >> 2u;
          let v81 = CA[(v80 * 4u) >> 2u];
          let v82 = p5 & 1u;
          let v83 = v82 * 16u;
          let v84 = v83 & 31u;
          let v85 = v81 >> v84;
          let v86 = v85 & 65535u;
          p11 = v86;
          break;
        }
        let v87 = p5 >> 2u;
        let v88 = v87 * 4u;
        let v89 = v88 >> 2u;
        let v90 = CA[(v89 * 4u) >> 2u];
        let v91 = p5 & 3u;
        let v92 = v91 * 8u;
        let v93 = v92 & 31u;
        let v94 = v90 >> v93;
        let v95 = v94 & 255u;
        p11 = v95;
        break;
      }
      loop {
        if v68 {
          loop {
            let v96 = p11 & 32768u;
            let v97 = v96 << 16u;
            let v98 = p11 >> 10u;
            let v99 = v98 & 31u;
            let v100 = p11 & 1023u;
            let v101 = (v99 == 31u);
            if v101 {
              let v102 = v97 | 2139095040u;
              let v103 = v100 << 13u;
              let v104 = v102 | v103;
              let v105 = bitcast<f32>(v104);
              p12 = v105;
              break;
            }
            let v106 = (v99 == 0u);
            if v106 {
              let v107 = (v100 == 0u);
              if v107 {
                let v108 = bitcast<f32>(v97);
                p12 = v108;
                break;
              }
              let v109 = f32(v100);
              let v110 = v109 * 5.9604645E-8f;
              let v111 = bitcast<u32>(v110);
              let v112 = v111 | v97;
              let v113 = bitcast<f32>(v112);
              p12 = v113;
              break;
            }
            let v114 = v99 + 112u;
            let v115 = v114 << 23u;
            let v116 = v97 | v115;
            let v117 = v100 << 13u;
            let v118 = v116 | v117;
            let v119 = bitcast<f32>(v118);
            p12 = v119;
            break;
          }
          p13 = p12;
          break;
        }
        let v120 = (v67 == 2u);
        if v120 {
          let v121 = p11 << 16u;
          let v122 = bitcast<f32>(v121);
          p13 = v122;
          break;
        }
        let v123 = bitcast<f32>(p11);
        p13 = v123;
        break;
      }
      loop {
        if v68 {
          p14 = v68;
        } else {
          let v124 = (v67 == 2u);
          p14 = v124;
        }
        if p14 {
          p16 = 2u;
          break;
        }
        let v125 = (v67 == 6u);
        if v125 {
          p15 = v125;
        } else {
          let v126 = (v67 == 7u);
          p15 = v126;
        }
        if p15 {
          p16 = 1u;
          break;
        }
        let v127 = (v67 == 5u);
        if v127 {
          p16 = 8u;
          break;
        }
        p16 = 4u;
        break;
      }
      loop {
        let v128 = (p16 == 4u);
        if v128 {
          let v129 = p6 * 4u;
          let v130 = v129 >> 2u;
          let v131 = CB[(v130 * 4u) >> 2u];
          p17 = v131;
          break;
        }
        let v132 = (p16 == 2u);
        if v132 {
          let v133 = p6 >> 1u;
          let v134 = v133 * 4u;
          let v135 = v134 >> 2u;
          let v136 = CB[(v135 * 4u) >> 2u];
          let v137 = p6 & 1u;
          let v138 = v137 * 16u;
          let v139 = v138 & 31u;
          let v140 = v136 >> v139;
          let v141 = v140 & 65535u;
          p17 = v141;
          break;
        }
        let v142 = p6 >> 2u;
        let v143 = v142 * 4u;
        let v144 = v143 >> 2u;
        let v145 = CB[(v144 * 4u) >> 2u];
        let v146 = p6 & 3u;
        let v147 = v146 * 8u;
        let v148 = v147 & 31u;
        let v149 = v145 >> v148;
        let v150 = v149 & 255u;
        p17 = v150;
        break;
      }
      loop {
        if v68 {
          loop {
            let v151 = p17 & 32768u;
            let v152 = v151 << 16u;
            let v153 = p17 >> 10u;
            let v154 = v153 & 31u;
            let v155 = p17 & 1023u;
            let v156 = (v154 == 31u);
            if v156 {
              let v157 = v152 | 2139095040u;
              let v158 = v155 << 13u;
              let v159 = v157 | v158;
              let v160 = bitcast<f32>(v159);
              p18 = v160;
              break;
            }
            let v161 = (v154 == 0u);
            if v161 {
              let v162 = (v155 == 0u);
              if v162 {
                let v163 = bitcast<f32>(v152);
                p18 = v163;
                break;
              }
              let v164 = f32(v155);
              let v165 = v164 * 5.9604645E-8f;
              let v166 = bitcast<u32>(v165);
              let v167 = v166 | v152;
              let v168 = bitcast<f32>(v167);
              p18 = v168;
              break;
            }
            let v169 = v154 + 112u;
            let v170 = v169 << 23u;
            let v171 = v152 | v170;
            let v172 = v155 << 13u;
            let v173 = v171 | v172;
            let v174 = bitcast<f32>(v173);
            p18 = v174;
            break;
          }
          p19 = p18;
          break;
        }
        let v175 = (v67 == 2u);
        if v175 {
          let v176 = p17 << 16u;
          let v177 = bitcast<f32>(v176);
          p19 = v177;
          break;
        }
        let v178 = bitcast<f32>(p17);
        p19 = v178;
        break;
      }
      let v179 = bitcast<u32>(p13);
      let v180 = v179 & 2139095040u;
      let v181 = (v180 == 2139095040u);
      if v181 {
        let v182 = v179 & 8388607u;
        let v183 = (v182 != 0u);
        p20 = v183;
      } else {
        p20 = v181;
      }
      let v184 = !p20;
      if v184 {
        let v185 = bitcast<u32>(p19);
        let v186 = v185 & 2139095040u;
        let v187 = (v186 == 2139095040u);
        if v187 {
          let v188 = v185 & 8388607u;
          let v189 = (v188 != 0u);
          p21 = v189;
        } else {
          p21 = v187;
        }
        let v190 = !p21;
        p22 = v190;
      } else {
        p22 = v184;
      }
      if p22 {
        let v191 = cp[1][0];
        switch v191 {
          case 0u: {
            let v192 = (p13 == p19);
            p23 = v192;
          }
          case 1u: {
            let v193 = (p13 < p19);
            p23 = v193;
          }
          case 2u: {
            let v194 = (p13 > p19);
            p23 = v194;
          }
          case 3u: {
            let v195 = (p13 <= p19);
            p23 = v195;
          }
          default: {
            let v196 = (p13 >= p19);
            p23 = v196;
          }
        }
        p24 = p23;
      } else {
        p24 = false;
      }
      if p24 {
        p25 = 1u;
      } else {
        p25 = 0u;
      }
      let v197 = p2 * 8u;
      let v198 = v197 & 31u;
      let v199 = 255u << v198;
      let v200 = ~v199;
      let v201 = p1 & v200;
      let v202 = p25 << v198;
      let v203 = v202 & v199;
      let v204 = v201 | v203;
      p26 = v204;
      continuing {
        v205 = p2 + 1u;
        p1 = p26;
        p2 = v205;
      }
    }
    CO[(v43 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
