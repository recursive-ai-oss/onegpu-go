var<private> kErfInv: array<f32, 80>;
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
  var v36: bool;
  var v86: u32;
  var v108: u32;
  var v188: u32;
  let v24 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v24;
  let v25 = a_QtDequant_gid;
  let v26 = a_QtDequant_tid;
  loop {
    let v27 = dq[0][3];
    let v28 = v25[1];
    let v29 = v28 * v27;
    let v30 = v25[0];
    let v31 = v29 + v30;
    let v32 = v31 * 256u;
    let v33 = v26[0];
    let v34 = v32 + v33;
    let v35 = dq[0][2];
    loop {
      v36 = (v35 == 1u);
      if v36 {
        p1 = v36;
      } else {
        let v37 = (v35 == 2u);
        p1 = v37;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v38 = (v35 == 6u);
      if v38 {
        p2 = v38;
      } else {
        let v39 = (v35 == 7u);
        p2 = v39;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v40 = (v35 == 5u);
      if v40 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v41 = 4u / p3;
    let v42 = dq[2][1];
    let v43 = v42 / v41;
    let v44 = v34 + v43;
    let v45 = v44 * v41;
    let v46 = dq[0][0];
    let v47 = v42 + v46;
    let v48 = (v45 >= v47);
    if v48 {
      break;
    }
    let v49 = (v41 > 1u);
    if v49 {
      let v50 = v44 * 4u;
      let v51 = v50 >> 2u;
      let v52 = DO[(v51 * 4u) >> 2u];
      p4 = v52;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v53 = (p6 < v41);
      if !(v53) {
        break;
      }
      let v54 = v45 + p6;
      let v55 = i32(v54);
      let v56 = i32(v42);
      let v57 = v55 - v56;
      let v58 = (v57 < 0i);
      if v58 {
        p7 = v58;
      } else {
        let v59 = i32(v46);
        let v60 = (v57 >= v59);
        p7 = v60;
      }
      if p7 {
        p24 = p5;
        continue;
      }
      let v61 = u32(v57);
      let v62 = dq[1][2];
      let v63 = (v62 != 0u);
      if v63 {
        let v64 = dq[1][0];
        let v65 = v61 / v64;
        let v66 = dq[1][1];
        let v67 = v65 % v66;
        p8 = v67;
      } else {
        p8 = 0u;
      }
      let v68 = dq[1][3];
      let v69 = (v68 != 0u);
      if v69 {
        let v70 = dq[0][1];
        let v71 = dq[2][3];
        let v72 = v71 + p8;
        loop {
          let v73 = (v70 == 3u);
          if v73 {
            let v74 = v72 * 4u;
            let v75 = v74 >> 2u;
            let v76 = DZ[(v75 * 4u) >> 2u];
            let v77 = i32(v76);
            p9 = v77;
            break;
          }
          loop {
            let v78 = v72 >> 2u;
            let v79 = v78 * 4u;
            let v80 = v79 >> 2u;
            let v81 = DZ[(v80 * 4u) >> 2u];
            let v82 = v72 & 3u;
            let v83 = v82 * 8u;
            let v84 = v83 & 31u;
            let v85 = v81 >> v84;
            v86 = v85 & 255u;
            break;
          }
          let v87 = (v70 == 7u);
          if v87 {
            let v88 = v86 << 24u;
            let v89 = i32(v88);
            let v90 = v89 >> (u32(24i));
            p9 = v90;
            break;
          }
          let v91 = i32(v86);
          p9 = v91;
          break;
        }
        p10 = p9;
      } else {
        p10 = 0i;
      }
      let v92 = dq[0][1];
      let v93 = dq[2][0];
      let v94 = v93 + v61;
      loop {
        let v95 = (v92 == 3u);
        if v95 {
          let v96 = v94 * 4u;
          let v97 = v96 >> 2u;
          let v98 = DX[(v97 * 4u) >> 2u];
          let v99 = i32(v98);
          p11 = v99;
          break;
        }
        loop {
          let v100 = v94 >> 2u;
          let v101 = v100 * 4u;
          let v102 = v101 >> 2u;
          let v103 = DX[(v102 * 4u) >> 2u];
          let v104 = v94 & 3u;
          let v105 = v104 * 8u;
          let v106 = v105 & 31u;
          let v107 = v103 >> v106;
          v108 = v107 & 255u;
          break;
        }
        let v109 = (v92 == 7u);
        if v109 {
          let v110 = v108 << 24u;
          let v111 = i32(v110);
          let v112 = v111 >> (u32(24i));
          p11 = v112;
          break;
        }
        let v113 = i32(v108);
        p11 = v113;
        break;
      }
      let v114 = dq[2][2];
      let v115 = v114 + p8;
      let v116 = v115 * 4u;
      let v117 = v116 >> 2u;
      let v118 = DS[(v117 * 4u) >> 2u];
      let v119 = bitcast<f32>(v118);
      let v120 = p11 - p10;
      let v121 = f32(v120);
      let v122 = v121 * v119;
      loop {
        if v36 {
          loop {
            let v123 = bitcast<u32>(v122);
            let v124 = v123 >> 16u;
            let v125 = v124 & 32768u;
            let v126 = v123 & 2147483647u;
            let v127 = (v126 > 2139095040u);
            if v127 {
              let v128 = v125 | 32256u;
              p20 = v128;
              break;
            }
            let v129 = (v126 >= 1199566848u);
            if v129 {
              let v130 = v125 | 31744u;
              p20 = v130;
              break;
            }
            let v131 = (v126 < 855638017u);
            if v131 {
              p20 = v125;
              break;
            }
            let v132 = v126 >> 23u;
            let v133 = (v132 < 113u);
            if v133 {
              let v134 = v126 & 8388607u;
              let v135 = v134 | 8388608u;
              let v136 = 126u - v132;
              let v137 = v136 & 31u;
              let v138 = v135 >> v137;
              let v139 = 1u << v137;
              let v140 = v139 - 1u;
              let v141 = v135 & v140;
              let v142 = v136 - 1u;
              let v143 = v142 & 31u;
              let v144 = 1u << v143;
              let v145 = (v141 > v144);
              if v145 {
                p18 = v145;
              } else {
                let v146 = (v141 == v144);
                if v146 {
                  let v147 = v138 & 1u;
                  let v148 = (v147 != 0u);
                  p17 = v148;
                } else {
                  p17 = v146;
                }
                p18 = p17;
              }
              if p18 {
                let v149 = v138 + 1u;
                p19 = v149;
              } else {
                p19 = v138;
              }
              let v150 = v125 | p19;
              p20 = v150;
              break;
            }
            let v151 = v126 & 8388607u;
            let v152 = v132 - 112u;
            let v153 = v152 << 10u;
            let v154 = v151 >> 13u;
            let v155 = v153 | v154;
            let v156 = v151 & 8191u;
            let v157 = (v156 > 4096u);
            if v157 {
              p15 = v157;
            } else {
              let v158 = (v156 == 4096u);
              if v158 {
                let v159 = v155 & 1u;
                let v160 = (v159 != 0u);
                p14 = v160;
              } else {
                p14 = v158;
              }
              p15 = p14;
            }
            if p15 {
              let v161 = v155 + 1u;
              p16 = v161;
            } else {
              p16 = v155;
            }
            let v162 = v125 | p16;
            p20 = v162;
            break;
          }
          p21 = p20;
          break;
        }
        let v163 = (v35 == 2u);
        if v163 {
          loop {
            let v164 = bitcast<u32>(v122);
            let v165 = v164 & 2139095040u;
            let v166 = (v165 == 2139095040u);
            if v166 {
              let v167 = v164 & 8388607u;
              let v168 = (v167 != 0u);
              p12 = v168;
            } else {
              p12 = v166;
            }
            if p12 {
              let v169 = v164 >> 16u;
              let v170 = v169 | 64u;
              let v171 = v170 & 65535u;
              p13 = v171;
              break;
            }
            let v172 = v164 + 32767u;
            let v173 = v164 >> 16u;
            let v174 = v173 & 1u;
            let v175 = v172 + v174;
            let v176 = v175 >> 16u;
            p13 = v176;
            break;
          }
          p21 = p13;
          break;
        }
        let v177 = bitcast<u32>(v122);
        p21 = v177;
        break;
      }
      if v49 {
        let v178 = p3 * 8u;
        let v179 = p6 * v178;
        let v180 = (p3 == 2u);
        if v180 {
          p22 = 65535u;
        } else {
          p22 = 255u;
        }
        let v181 = v179 & 31u;
        let v182 = p22 << v181;
        let v183 = ~v182;
        let v184 = p5 & v183;
        let v185 = p21 << v181;
        let v186 = v185 & v182;
        let v187 = v184 | v186;
        p23 = v187;
      } else {
        p23 = p21;
      }
      p24 = p23;
      continuing {
        v188 = p6 + 1u;
        p5 = p24;
        p6 = v188;
      }
    }
    let v189 = v44 * 4u;
    let v190 = v189 >> 2u;
    DO[(v190 * 4u) >> 2u] = p5;
    break;
  }
  return;
}
