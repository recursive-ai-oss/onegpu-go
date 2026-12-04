var<private> kErfInv: array<f32, 80>;
@group(0) @binding(7) var<uniform> op: array<vec4<u32>, 3>;
@group(0) @binding(3) var<storage, read_write> OL: array<u32>;
@group(0) @binding(5) var<storage, read_write> OS: array<u32>;
@group(0) @binding(6) var<storage, read_write> OO: array<atomic<u32>>;

@compute @workgroup_size(256, 1, 1)
fn RcOutY(@builtin(workgroup_id) a_RcOutY_gid: vec3<u32>, @builtin(local_invocation_id) a_RcOutY_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: bool;
  var p7: bool;
  var p8: u32;
  var p9: f32;
  var p10: bool;
  var p11: u32;
  var p12: bool;
  var p13: bool;
  var p14: u32;
  var p15: bool;
  var p16: bool;
  var p17: u32;
  var p18: u32;
  var p19: u32;
  let v19 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v19;
  let v20 = a_RcOutY_gid;
  let v21 = a_RcOutY_tid;
  loop {
    let v22 = v20[1];
    let v23 = op[2][0];
    let v24 = v22 * v23;
    let v25 = v20[0];
    let v26 = v24 + v25;
    let v27 = v26 * 256u;
    let v28 = v21[0];
    let v29 = v27 + v28;
    let v30 = op[0][0];
    let v31 = v30 & 4u;
    let v32 = (v31 != 0u);
    if v32 {
      p1 = 2u;
    } else {
      p1 = 1u;
    }
    let v33 = op[0][1];
    let v34 = v33 * p1;
    let v35 = op[0][2];
    let v36 = v34 * v35;
    let v37 = op[0][3];
    let v38 = v36 * v37;
    let v39 = (v29 >= v38);
    if v39 {
      break;
    }
    let v40 = v29 % v37;
    let v41 = v29 / v37;
    let v42 = v30 & 2u;
    let v43 = (v42 != 0u);
    if v43 {
      let v44 = v41 % p1;
      let v45 = v41 / p1;
      let v46 = v45 % v33;
      let v47 = v45 / v33;
      p2 = v46;
      p3 = v44;
      p4 = v47;
    } else {
      let v48 = v41 % v35;
      let v49 = v41 / v35;
      let v50 = v49 % p1;
      let v51 = v49 / p1;
      p2 = v51;
      p3 = v50;
      p4 = v48;
    }
    loop {
      let v52 = v30 & 1u;
      let v53 = (v52 != 0u);
      if v53 {
        let v54 = op[1][1];
        let v55 = v54 + p4;
        let v56 = v55 * 4u;
        let v57 = v56 >> 2u;
        let v58 = OL[(v57 * 4u) >> 2u];
        let v59 = bitcast<i32>(v58);
        let v60 = i32(v33);
        let v61 = clamp(v59, 0i, v60);
        let v62 = u32(v61);
        p5 = v62;
        break;
      }
      p5 = v33;
      break;
    }
    let v63 = (p2 < p5);
    if v63 {
      let v64 = v30 & 8u;
      let v65 = (v64 != 0u);
      if v65 {
        p7 = v65;
      } else {
        let v66 = (p1 == 2u);
        if v66 {
          let v67 = (p3 == 1u);
          p6 = v67;
        } else {
          p6 = v66;
        }
        p7 = p6;
      }
      if p7 {
        let v68 = p5 - 1u;
        let v69 = v68 - p2;
        p8 = v69;
      } else {
        p8 = p2;
      }
      let v70 = p1 * v35;
      let v71 = v70 * v37;
      let v72 = op[1][3];
      let v73 = 5u + p8;
      let v74 = v73 * v71;
      let v75 = v72 + v74;
      let v76 = p3 * v35;
      let v77 = v76 + p4;
      let v78 = v77 * v37;
      let v79 = v75 + v78;
      let v80 = v79 + v40;
      let v81 = v80 * 4u;
      let v82 = v81 >> 2u;
      let v83 = OS[(v82 * 4u) >> 2u];
      let v84 = bitcast<f32>(v83);
      p9 = v84;
    } else {
      p9 = 0.0f;
    }
    let v85 = v30 >> 8u;
    let v86 = v85 & 3u;
    let v87 = op[1][2];
    let v88 = v87 + v29;
    loop {
      let v89 = (v86 == 0u);
      if v89 {
        let v90 = v88 * 4u;
        let v91 = v90 >> 2u;
        let v92 = bitcast<u32>(p9);
        atomicStore(&OO[(v91 * 4u) >> 2u], v92);
        break;
      }
      loop {
        let v93 = (v86 == 1u);
        if v93 {
          loop {
            let v94 = bitcast<u32>(p9);
            let v95 = v94 >> 16u;
            let v96 = v95 & 32768u;
            let v97 = v94 & 2147483647u;
            let v98 = (v97 > 2139095040u);
            if v98 {
              let v99 = v96 | 32256u;
              p18 = v99;
              break;
            }
            let v100 = (v97 >= 1199566848u);
            if v100 {
              let v101 = v96 | 31744u;
              p18 = v101;
              break;
            }
            let v102 = (v97 < 855638017u);
            if v102 {
              p18 = v96;
              break;
            }
            let v103 = v97 >> 23u;
            let v104 = (v103 < 113u);
            if v104 {
              let v105 = v97 & 8388607u;
              let v106 = v105 | 8388608u;
              let v107 = 126u - v103;
              let v108 = v107 & 31u;
              let v109 = v106 >> v108;
              let v110 = 1u << v108;
              let v111 = v110 - 1u;
              let v112 = v106 & v111;
              let v113 = v107 - 1u;
              let v114 = v113 & 31u;
              let v115 = 1u << v114;
              let v116 = (v112 > v115);
              if v116 {
                p16 = v116;
              } else {
                let v117 = (v112 == v115);
                if v117 {
                  let v118 = v109 & 1u;
                  let v119 = (v118 != 0u);
                  p15 = v119;
                } else {
                  p15 = v117;
                }
                p16 = p15;
              }
              if p16 {
                let v120 = v109 + 1u;
                p17 = v120;
              } else {
                p17 = v109;
              }
              let v121 = v96 | p17;
              p18 = v121;
              break;
            }
            let v122 = v97 & 8388607u;
            let v123 = v103 - 112u;
            let v124 = v123 << 10u;
            let v125 = v122 >> 13u;
            let v126 = v124 | v125;
            let v127 = v122 & 8191u;
            let v128 = (v127 > 4096u);
            if v128 {
              p13 = v128;
            } else {
              let v129 = (v127 == 4096u);
              if v129 {
                let v130 = v126 & 1u;
                let v131 = (v130 != 0u);
                p12 = v131;
              } else {
                p12 = v129;
              }
              p13 = p12;
            }
            if p13 {
              let v132 = v126 + 1u;
              p14 = v132;
            } else {
              p14 = v126;
            }
            let v133 = v96 | p14;
            p18 = v133;
            break;
          }
          p19 = p18;
          break;
        }
        let v134 = (v86 == 2u);
        if v134 {
          loop {
            let v135 = bitcast<u32>(p9);
            let v136 = v135 & 2139095040u;
            let v137 = (v136 == 2139095040u);
            if v137 {
              let v138 = v135 & 8388607u;
              let v139 = (v138 != 0u);
              p10 = v139;
            } else {
              p10 = v137;
            }
            if p10 {
              let v140 = v135 >> 16u;
              let v141 = v140 | 64u;
              let v142 = v141 & 65535u;
              p11 = v142;
              break;
            }
            let v143 = v135 + 32767u;
            let v144 = v135 >> 16u;
            let v145 = v144 & 1u;
            let v146 = v143 + v145;
            let v147 = v146 >> 16u;
            p11 = v147;
            break;
          }
          p19 = p11;
          break;
        }
        let v148 = bitcast<u32>(p9);
        p19 = v148;
        break;
      }
      let v149 = v88 & 1u;
      let v150 = v149 * 16u;
      let v151 = v88 >> 1u;
      let v152 = v151 * 4u;
      let v153 = v152 >> 2u;
      let v154 = v150 & 31u;
      let v155 = 65535u << v154;
      let v156 = ~v155;
      let v157 = atomicAnd(&OO[(v153 * 4u) >> 2u], v156);
      let v158 = p19 & 65535u;
      let v159 = v158 << v154;
      let v160 = atomicOr(&OO[(v153 * 4u) >> 2u], v159);
      break;
    }
    break;
  }
  return;
}
