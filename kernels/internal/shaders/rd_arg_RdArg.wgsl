var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> ap: array<vec4<u32>, 2>;
@group(0) @binding(0) var<storage, read_write> AX: array<u32>;
@group(0) @binding(2) var<storage, read_write> AO: array<u32>;
var<workgroup> ash: array<f32, 256>;
var<workgroup> aidx: array<u32, 256>;

@compute @workgroup_size(256, 1, 1)
fn RdArg(@builtin(workgroup_id) a_RdArg_gid: vec3<u32>, @builtin(local_invocation_id) a_RdArg_tid: vec3<u32>) {
  var p1: f32;
  var p2: u32;
  var p3: u32;
  var p4: u32;
  var p5: bool;
  var p6: bool;
  var p7: bool;
  var p8: bool;
  var p9: bool;
  var p10: bool;
  var p11: bool;
  var p12: bool;
  var p13: bool;
  var p14: bool;
  var p15: u32;
  var p16: u32;
  var p17: f32;
  var p18: f32;
  var p19: bool;
  var p20: bool;
  var p21: bool;
  var p22: bool;
  var p23: bool;
  var p24: bool;
  var p25: bool;
  var p26: f32;
  var p27: u32;
  var v51: bool;
  let v27 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v27;
  let v28 = a_RdArg_gid;
  let v29 = a_RdArg_tid;
  loop {
    let v30 = v28[1];
    let v31 = ap[1][3];
    let v32 = v30 * v31;
    let v33 = v28[0];
    let v34 = v32 + v33;
    let v35 = v29[0];
    let v36 = ap[1][0];
    let v37 = (v34 >= v36);
    if v37 {
      break;
    }
    let v38 = ap[0][2];
    let v39 = ap[1][2];
    let v40 = v34 / v39;
    let v41 = ap[1][1];
    let v42 = v40 * v41;
    let v43 = v42 * v39;
    let v44 = v38 + v43;
    let v45 = v34 % v39;
    let v46 = v44 + v45;
    p1 = 0.0f;
    p2 = 4294967295u;
    p3 = v35;
    loop {
      let v47 = (p3 < v41);
      if !(v47) {
        break;
      }
      let v48 = ap[0][1];
      let v49 = p3 * v39;
      let v50 = v46 + v49;
      loop {
        v51 = (v48 == 1u);
        if v51 {
          p13 = v51;
        } else {
          let v52 = (v48 == 2u);
          p13 = v52;
        }
        if p13 {
          p15 = 2u;
          break;
        }
        let v53 = (v48 == 6u);
        if v53 {
          p14 = v53;
        } else {
          let v54 = (v48 == 7u);
          p14 = v54;
        }
        if p14 {
          p15 = 1u;
          break;
        }
        let v55 = (v48 == 5u);
        if v55 {
          p15 = 8u;
          break;
        }
        p15 = 4u;
        break;
      }
      loop {
        let v56 = (p15 == 4u);
        if v56 {
          let v57 = v50 * 4u;
          let v58 = v57 >> 2u;
          let v59 = AX[(v58 * 4u) >> 2u];
          p16 = v59;
          break;
        }
        let v60 = (p15 == 2u);
        if v60 {
          let v61 = v50 >> 1u;
          let v62 = v61 * 4u;
          let v63 = v62 >> 2u;
          let v64 = AX[(v63 * 4u) >> 2u];
          let v65 = v50 & 1u;
          let v66 = v65 * 16u;
          let v67 = v66 & 31u;
          let v68 = v64 >> v67;
          let v69 = v68 & 65535u;
          p16 = v69;
          break;
        }
        let v70 = v50 >> 2u;
        let v71 = v70 * 4u;
        let v72 = v71 >> 2u;
        let v73 = AX[(v72 * 4u) >> 2u];
        let v74 = v50 & 3u;
        let v75 = v74 * 8u;
        let v76 = v75 & 31u;
        let v77 = v73 >> v76;
        let v78 = v77 & 255u;
        p16 = v78;
        break;
      }
      loop {
        if v51 {
          loop {
            let v79 = p16 & 32768u;
            let v80 = v79 << 16u;
            let v81 = p16 >> 10u;
            let v82 = v81 & 31u;
            let v83 = p16 & 1023u;
            let v84 = (v82 == 31u);
            if v84 {
              let v85 = v80 | 2139095040u;
              let v86 = v83 << 13u;
              let v87 = v85 | v86;
              let v88 = bitcast<f32>(v87);
              p17 = v88;
              break;
            }
            let v89 = (v82 == 0u);
            if v89 {
              let v90 = (v83 == 0u);
              if v90 {
                let v91 = bitcast<f32>(v80);
                p17 = v91;
                break;
              }
              let v92 = f32(v83);
              let v93 = v92 * 5.9604645E-8f;
              let v94 = bitcast<u32>(v93);
              let v95 = v94 | v80;
              let v96 = bitcast<f32>(v95);
              p17 = v96;
              break;
            }
            let v97 = v82 + 112u;
            let v98 = v97 << 23u;
            let v99 = v80 | v98;
            let v100 = v83 << 13u;
            let v101 = v99 | v100;
            let v102 = bitcast<f32>(v101);
            p17 = v102;
            break;
          }
          p18 = p17;
          break;
        }
        let v103 = (v48 == 2u);
        if v103 {
          let v104 = p16 << 16u;
          let v105 = bitcast<f32>(v104);
          p18 = v105;
          break;
        }
        let v106 = bitcast<f32>(p16);
        p18 = v106;
        break;
      }
      let v107 = (p2 == 4294967295u);
      if v107 {
        p25 = v107;
      } else {
        loop {
          let v108 = bitcast<u32>(p18);
          let v109 = v108 & 2139095040u;
          let v110 = (v109 == 2139095040u);
          if v110 {
            let v111 = v108 & 8388607u;
            let v112 = (v111 != 0u);
            p19 = v112;
          } else {
            p19 = v110;
          }
          let v113 = bitcast<u32>(p1);
          let v114 = v113 & 2139095040u;
          let v115 = (v114 == 2139095040u);
          if v115 {
            let v116 = v113 & 8388607u;
            let v117 = (v116 != 0u);
            p20 = v117;
          } else {
            p20 = v115;
          }
          if p19 {
            p21 = p19;
          } else {
            p21 = p20;
          }
          if p21 {
            if p19 {
              p23 = p20;
            } else {
              p23 = p19;
            }
            if p23 {
              let v118 = (p3 < p2);
              p24 = v118;
              break;
            }
            p24 = p19;
            break;
          }
          let v119 = (p18 == p1);
          if v119 {
            let v120 = (p3 < p2);
            p24 = v120;
            break;
          }
          let v121 = ap[0][0];
          let v122 = (v121 != 0u);
          if v122 {
            let v123 = (p18 > p1);
            p22 = v123;
          } else {
            let v124 = (p18 < p1);
            p22 = v124;
          }
          p24 = p22;
          break;
        }
        p25 = p24;
      }
      if p25 {
        p26 = p18;
        p27 = p3;
      } else {
        p26 = p1;
        p27 = p2;
      }
      continuing {
        let v125 = p3 + 256u;
        p1 = p26;
        p2 = p27;
        p3 = v125;
      }
    }
    ash[v35] = p1;
    aidx[v35] = p2;
    workgroupBarrier();
    p4 = 128u;
    loop {
      let v126 = (p4 > 0u);
      if !(v126) {
        break;
      }
      let v127 = (v35 < p4);
      if v127 {
        let v128 = v35 + p4;
        let v129 = aidx[v128];
        let v130 = (v129 != 4294967295u);
        if v130 {
          let v131 = aidx[v35];
          let v132 = (v131 == 4294967295u);
          if v132 {
            p11 = v132;
          } else {
            let v133 = ash[v128];
            let v134 = ash[v35];
            let v135 = aidx[v35];
            loop {
              let v136 = bitcast<u32>(v133);
              let v137 = v136 & 2139095040u;
              let v138 = (v137 == 2139095040u);
              if v138 {
                let v139 = v136 & 8388607u;
                let v140 = (v139 != 0u);
                p5 = v140;
              } else {
                p5 = v138;
              }
              let v141 = bitcast<u32>(v134);
              let v142 = v141 & 2139095040u;
              let v143 = (v142 == 2139095040u);
              if v143 {
                let v144 = v141 & 8388607u;
                let v145 = (v144 != 0u);
                p6 = v145;
              } else {
                p6 = v143;
              }
              if p5 {
                p7 = p5;
              } else {
                p7 = p6;
              }
              if p7 {
                if p5 {
                  p9 = p6;
                } else {
                  p9 = p5;
                }
                if p9 {
                  let v146 = (v129 < v135);
                  p10 = v146;
                  break;
                }
                p10 = p5;
                break;
              }
              let v147 = (v133 == v134);
              if v147 {
                let v148 = (v129 < v135);
                p10 = v148;
                break;
              }
              let v149 = ap[0][0];
              let v150 = (v149 != 0u);
              if v150 {
                let v151 = (v133 > v134);
                p8 = v151;
              } else {
                let v152 = (v133 < v134);
                p8 = v152;
              }
              p10 = p8;
              break;
            }
            p11 = p10;
          }
          p12 = p11;
        } else {
          p12 = v130;
        }
        if p12 {
          let v153 = ash[v128];
          ash[v35] = v153;
          aidx[v35] = v129;
        }
      }
      workgroupBarrier();
      continuing {
        let v154 = p4 >> 1u;
        p4 = v154;
      }
    }
    let v155 = (v35 == 0u);
    if v155 {
      let v156 = ap[0][3];
      let v157 = v156 + v34;
      let v158 = aidx[0];
      let v159 = v157 * 8u;
      let v160 = v159 >> 2u;
      AO[(v160 * 4u) >> 2u] = v158;
      let v161 = v159 + 4u;
      let v162 = v161 >> 2u;
      AO[(v162 * 4u) >> 2u] = 0u;
    }
    break;
  }
  return;
}
