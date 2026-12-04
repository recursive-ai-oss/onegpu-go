var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7f800000: u32 = 0x7f800000u;
var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> rp: array<vec4<u32>, 7>;
@group(0) @binding(1) var<storage, read_write> FP: array<u32>;
@group(0) @binding(2) var<storage, read_write> FO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn RdFinal(@builtin(workgroup_id) a_RdFinal_gid: vec3<u32>, @builtin(local_invocation_id) a_RdFinal_tid: vec3<u32>) {
  var p1: bool;
  var p2: bool;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: bool;
  var p8: f32;
  var p9: f32;
  var p10: u32;
  var p11: f32;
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
  var p24: bool;
  var p25: bool;
  var p26: bool;
  var p27: f32;
  var p28: f32;
  var p29: u32;
  var v40: bool;
  var v66: bool;
  var v169: u32;
  let v29 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v29;
  let v30 = a_RdFinal_gid;
  let v31 = a_RdFinal_tid;
  loop {
    let v32 = v30[1];
    let v33 = rp[2][1];
    let v34 = v32 * v33;
    let v35 = v30[0];
    let v36 = v34 + v35;
    let v37 = v31[0];
    let v38 = (v37 != 0u);
    if v38 {
      break;
    }
    let v39 = rp[0][1];
    loop {
      v40 = (v39 == 1u);
      if v40 {
        p1 = v40;
      } else {
        let v41 = (v39 == 2u);
        p1 = v41;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v42 = (v39 == 6u);
      if v42 {
        p2 = v42;
      } else {
        let v43 = (v39 == 7u);
        p2 = v43;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v44 = (v39 == 5u);
      if v44 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v45 = 4u / p3;
    let v46 = rp[0][3];
    let v47 = v46 / v45;
    let v48 = v36 + v47;
    let v49 = v48 * v45;
    let v50 = rp[1][0];
    let v51 = v46 + v50;
    let v52 = (v49 >= v51);
    if v52 {
      break;
    }
    let v53 = (v45 > 1u);
    if v53 {
      let v54 = v48 * 4u;
      let v55 = v54 >> 2u;
      let v56 = FO[(v55 * 4u) >> 2u];
      p4 = v56;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v57 = (p6 < v45);
      if !(v57) {
        break;
      }
      let v58 = v49 + p6;
      let v59 = i32(v58);
      let v60 = i32(v46);
      let v61 = v59 - v60;
      let v62 = (v61 < 0i);
      if v62 {
        p7 = v62;
      } else {
        let v63 = i32(v50);
        let v64 = (v61 >= v63);
        p7 = v64;
      }
      if p7 {
        p29 = p5;
        continue;
      }
      let v65 = rp[0][0];
      loop {
        v66 = (v65 == 4u);
        if v66 {
          p8 = 1.0f;
          break;
        }
        let v67 = (v65 == 2u);
        if v67 {
          p8 = bitcast<f32>(const_bits_ff800000);
          break;
        }
        let v68 = (v65 == 3u);
        if v68 {
          p8 = bitcast<f32>(const_bits_7f800000);
          break;
        }
        p8 = 0.0f;
        break;
      }
      p9 = p8;
      p10 = 0u;
      loop {
        let v69 = rp[1][2];
        let v70 = (p10 < v69);
        if !(v70) {
          break;
        }
        let v71 = rp[2][0];
        let v72 = u32(v61);
        let v73 = v72 * v69;
        let v74 = v71 + v73;
        let v75 = v74 + p10;
        let v76 = v75 * 4u;
        let v77 = v76 >> 2u;
        let v78 = FP[(v77 * 4u) >> 2u];
        let v79 = bitcast<f32>(v78);
        loop {
          if v66 {
            let v80 = p9 * v79;
            p28 = v80;
            break;
          }
          let v81 = (v65 == 2u);
          if v81 {
            p24 = v81;
          } else {
            let v82 = (v65 == 3u);
            p24 = v82;
          }
          if p24 {
            let v83 = bitcast<u32>(p9);
            let v84 = v83 & 2139095040u;
            let v85 = (v84 == 2139095040u);
            if v85 {
              let v86 = v83 & 8388607u;
              let v87 = (v86 != 0u);
              p25 = v87;
            } else {
              p25 = v85;
            }
            if p25 {
              p28 = p9;
              break;
            }
            let v88 = v78 & 2139095040u;
            let v89 = (v88 == 2139095040u);
            if v89 {
              let v90 = v78 & 8388607u;
              let v91 = (v90 != 0u);
              p26 = v91;
            } else {
              p26 = v89;
            }
            if p26 {
              p28 = v79;
              break;
            }
            if v81 {
              let v92 = max(p9, v79);
              p27 = v92;
            } else {
              let v93 = min(p9, v79);
              p27 = v93;
            }
            p28 = p27;
            break;
          }
          let v94 = p9 + v79;
          p28 = v94;
          break;
        }
        continuing {
          let v95 = p10 + 1u;
          p9 = p28;
          p10 = v95;
        }
      }
      let v96 = rp[1][1];
      loop {
        let v97 = (v65 == 1u);
        if v97 {
          let v98 = f32(v96);
          let v99 = p9 / v98;
          p11 = v99;
          break;
        }
        let v100 = (v65 == 6u);
        if v100 {
          let v101 = sqrt(p9);
          p11 = v101;
          break;
        }
        let v102 = (v65 == 8u);
        if v102 {
          let v103 = log(p9);
          p11 = v103;
          break;
        }
        p11 = p9;
        break;
      }
      loop {
        if v40 {
          loop {
            let v104 = bitcast<u32>(p11);
            let v105 = v104 >> 16u;
            let v106 = v105 & 32768u;
            let v107 = v104 & 2147483647u;
            let v108 = (v107 > 2139095040u);
            if v108 {
              let v109 = v106 | 32256u;
              p20 = v109;
              break;
            }
            let v110 = (v107 >= 1199566848u);
            if v110 {
              let v111 = v106 | 31744u;
              p20 = v111;
              break;
            }
            let v112 = (v107 < 855638017u);
            if v112 {
              p20 = v106;
              break;
            }
            let v113 = v107 >> 23u;
            let v114 = (v113 < 113u);
            if v114 {
              let v115 = v107 & 8388607u;
              let v116 = v115 | 8388608u;
              let v117 = 126u - v113;
              let v118 = v117 & 31u;
              let v119 = v116 >> v118;
              let v120 = 1u << v118;
              let v121 = v120 - 1u;
              let v122 = v116 & v121;
              let v123 = v117 - 1u;
              let v124 = v123 & 31u;
              let v125 = 1u << v124;
              let v126 = (v122 > v125);
              if v126 {
                p18 = v126;
              } else {
                let v127 = (v122 == v125);
                if v127 {
                  let v128 = v119 & 1u;
                  let v129 = (v128 != 0u);
                  p17 = v129;
                } else {
                  p17 = v127;
                }
                p18 = p17;
              }
              if p18 {
                let v130 = v119 + 1u;
                p19 = v130;
              } else {
                p19 = v119;
              }
              let v131 = v106 | p19;
              p20 = v131;
              break;
            }
            let v132 = v107 & 8388607u;
            let v133 = v113 - 112u;
            let v134 = v133 << 10u;
            let v135 = v132 >> 13u;
            let v136 = v134 | v135;
            let v137 = v132 & 8191u;
            let v138 = (v137 > 4096u);
            if v138 {
              p15 = v138;
            } else {
              let v139 = (v137 == 4096u);
              if v139 {
                let v140 = v136 & 1u;
                let v141 = (v140 != 0u);
                p14 = v141;
              } else {
                p14 = v139;
              }
              p15 = p14;
            }
            if p15 {
              let v142 = v136 + 1u;
              p16 = v142;
            } else {
              p16 = v136;
            }
            let v143 = v106 | p16;
            p20 = v143;
            break;
          }
          p21 = p20;
          break;
        }
        let v144 = (v39 == 2u);
        if v144 {
          loop {
            let v145 = bitcast<u32>(p11);
            let v146 = v145 & 2139095040u;
            let v147 = (v146 == 2139095040u);
            if v147 {
              let v148 = v145 & 8388607u;
              let v149 = (v148 != 0u);
              p12 = v149;
            } else {
              p12 = v147;
            }
            if p12 {
              let v150 = v145 >> 16u;
              let v151 = v150 | 64u;
              let v152 = v151 & 65535u;
              p13 = v152;
              break;
            }
            let v153 = v145 + 32767u;
            let v154 = v145 >> 16u;
            let v155 = v154 & 1u;
            let v156 = v153 + v155;
            let v157 = v156 >> 16u;
            p13 = v157;
            break;
          }
          p21 = p13;
          break;
        }
        let v158 = bitcast<u32>(p11);
        p21 = v158;
        break;
      }
      if v53 {
        let v159 = p3 * 8u;
        let v160 = p6 * v159;
        let v161 = (p3 == 2u);
        if v161 {
          p22 = 65535u;
        } else {
          p22 = 255u;
        }
        let v162 = v160 & 31u;
        let v163 = p22 << v162;
        let v164 = ~v163;
        let v165 = p5 & v164;
        let v166 = p21 << v162;
        let v167 = v166 & v163;
        let v168 = v165 | v167;
        p23 = v168;
      } else {
        p23 = p21;
      }
      p29 = p23;
      continuing {
        v169 = p6 + 1u;
        p5 = p29;
        p6 = v169;
      }
    }
    let v170 = v48 * 4u;
    let v171 = v170 >> 2u;
    FO[(v171 * 4u) >> 2u] = p5;
    break;
  }
  return;
}
