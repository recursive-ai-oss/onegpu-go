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
  var v50: bool;
  let v27 = a_RdArg_gid;
  let v28 = a_RdArg_tid;
  loop {
    let v29 = v27[1];
    let v30 = ap[1][3];
    let v31 = v29 * v30;
    let v32 = v27[0];
    let v33 = v31 + v32;
    let v34 = v28[0];
    let v35 = ap[1][0];
    let v36 = (v33 >= v35);
    if v36 {
      break;
    }
    let v37 = ap[0][2];
    let v38 = ap[1][2];
    let v39 = v33 / v38;
    let v40 = ap[1][1];
    let v41 = v39 * v40;
    let v42 = v41 * v38;
    let v43 = v37 + v42;
    let v44 = v33 % v38;
    let v45 = v43 + v44;
    p1 = 0.0f;
    p2 = 4294967295u;
    p3 = v34;
    loop {
      let v46 = (p3 < v40);
      if !(v46) {
        break;
      }
      let v47 = ap[0][1];
      let v48 = p3 * v38;
      let v49 = v45 + v48;
      loop {
        v50 = (v47 == 1u);
        if v50 {
          p13 = v50;
        } else {
          let v51 = (v47 == 2u);
          p13 = v51;
        }
        if p13 {
          p15 = 2u;
          break;
        }
        let v52 = (v47 == 6u);
        if v52 {
          p14 = v52;
        } else {
          let v53 = (v47 == 7u);
          p14 = v53;
        }
        if p14 {
          p15 = 1u;
          break;
        }
        let v54 = (v47 == 5u);
        if v54 {
          p15 = 8u;
          break;
        }
        p15 = 4u;
        break;
      }
      loop {
        let v55 = (p15 == 4u);
        if v55 {
          let v56 = v49 * 4u;
          let v57 = v56 >> 2u;
          let v58 = AX[(v57 * 4u) >> 2u];
          p16 = v58;
          break;
        }
        let v59 = (p15 == 2u);
        if v59 {
          let v60 = v49 >> 1u;
          let v61 = v60 * 4u;
          let v62 = v61 >> 2u;
          let v63 = AX[(v62 * 4u) >> 2u];
          let v64 = v49 & 1u;
          let v65 = v64 * 16u;
          let v66 = v65 & 31u;
          let v67 = v63 >> v66;
          let v68 = v67 & 65535u;
          p16 = v68;
          break;
        }
        let v69 = v49 >> 2u;
        let v70 = v69 * 4u;
        let v71 = v70 >> 2u;
        let v72 = AX[(v71 * 4u) >> 2u];
        let v73 = v49 & 3u;
        let v74 = v73 * 8u;
        let v75 = v74 & 31u;
        let v76 = v72 >> v75;
        let v77 = v76 & 255u;
        p16 = v77;
        break;
      }
      loop {
        if v50 {
          loop {
            let v78 = p16 & 32768u;
            let v79 = v78 << 16u;
            let v80 = p16 >> 10u;
            let v81 = v80 & 31u;
            let v82 = p16 & 1023u;
            let v83 = (v81 == 31u);
            if v83 {
              let v84 = v79 | 2139095040u;
              let v85 = v82 << 13u;
              let v86 = v84 | v85;
              let v87 = bitcast<f32>(v86);
              p17 = v87;
              break;
            }
            let v88 = (v81 == 0u);
            if v88 {
              let v89 = (v82 == 0u);
              if v89 {
                let v90 = bitcast<f32>(v79);
                p17 = v90;
                break;
              }
              let v91 = f32(v82);
              let v92 = v91 * 5.9604645E-8f;
              let v93 = bitcast<u32>(v92);
              let v94 = v93 | v79;
              let v95 = bitcast<f32>(v94);
              p17 = v95;
              break;
            }
            let v96 = v81 + 112u;
            let v97 = v96 << 23u;
            let v98 = v79 | v97;
            let v99 = v82 << 13u;
            let v100 = v98 | v99;
            let v101 = bitcast<f32>(v100);
            p17 = v101;
            break;
          }
          p18 = p17;
          break;
        }
        let v102 = (v47 == 2u);
        if v102 {
          let v103 = p16 << 16u;
          let v104 = bitcast<f32>(v103);
          p18 = v104;
          break;
        }
        let v105 = bitcast<f32>(p16);
        p18 = v105;
        break;
      }
      let v106 = (p2 == 4294967295u);
      if v106 {
        p25 = v106;
      } else {
        loop {
          let v107 = bitcast<u32>(p18);
          let v108 = v107 & 2139095040u;
          let v109 = (v108 == 2139095040u);
          if v109 {
            let v110 = v107 & 8388607u;
            let v111 = (v110 != 0u);
            p19 = v111;
          } else {
            p19 = v109;
          }
          let v112 = bitcast<u32>(p1);
          let v113 = v112 & 2139095040u;
          let v114 = (v113 == 2139095040u);
          if v114 {
            let v115 = v112 & 8388607u;
            let v116 = (v115 != 0u);
            p20 = v116;
          } else {
            p20 = v114;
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
              let v117 = (p3 < p2);
              p24 = v117;
              break;
            }
            p24 = p19;
            break;
          }
          let v118 = (p18 == p1);
          if v118 {
            let v119 = (p3 < p2);
            p24 = v119;
            break;
          }
          let v120 = ap[0][0];
          let v121 = (v120 != 0u);
          if v121 {
            let v122 = (p18 > p1);
            p22 = v122;
          } else {
            let v123 = (p18 < p1);
            p22 = v123;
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
        let v124 = p3 + 256u;
        p1 = p26;
        p2 = p27;
        p3 = v124;
      }
    }
    ash[v34] = p1;
    aidx[v34] = p2;
    workgroupBarrier();
    p4 = 128u;
    loop {
      let v125 = (p4 > 0u);
      if !(v125) {
        break;
      }
      let v126 = (v34 < p4);
      if v126 {
        let v127 = v34 + p4;
        let v128 = aidx[v127];
        let v129 = (v128 != 4294967295u);
        if v129 {
          let v130 = aidx[v34];
          let v131 = (v130 == 4294967295u);
          if v131 {
            p11 = v131;
          } else {
            let v132 = ash[v127];
            let v133 = ash[v34];
            let v134 = aidx[v34];
            loop {
              let v135 = bitcast<u32>(v132);
              let v136 = v135 & 2139095040u;
              let v137 = (v136 == 2139095040u);
              if v137 {
                let v138 = v135 & 8388607u;
                let v139 = (v138 != 0u);
                p5 = v139;
              } else {
                p5 = v137;
              }
              let v140 = bitcast<u32>(v133);
              let v141 = v140 & 2139095040u;
              let v142 = (v141 == 2139095040u);
              if v142 {
                let v143 = v140 & 8388607u;
                let v144 = (v143 != 0u);
                p6 = v144;
              } else {
                p6 = v142;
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
                  let v145 = (v128 < v134);
                  p10 = v145;
                  break;
                }
                p10 = p5;
                break;
              }
              let v146 = (v132 == v133);
              if v146 {
                let v147 = (v128 < v134);
                p10 = v147;
                break;
              }
              let v148 = ap[0][0];
              let v149 = (v148 != 0u);
              if v149 {
                let v150 = (v132 > v133);
                p8 = v150;
              } else {
                let v151 = (v132 < v133);
                p8 = v151;
              }
              p10 = p8;
              break;
            }
            p11 = p10;
          }
          p12 = p11;
        } else {
          p12 = v129;
        }
        if p12 {
          let v152 = ash[v127];
          ash[v34] = v152;
          aidx[v34] = v128;
        }
      }
      workgroupBarrier();
      continuing {
        let v153 = p4 >> 1u;
        p4 = v153;
      }
    }
    let v154 = (v34 == 0u);
    if v154 {
      let v155 = ap[0][3];
      let v156 = v155 + v33;
      let v157 = aidx[0];
      let v158 = v156 * 8u;
      let v159 = v158 >> 2u;
      AO[(v159 * 4u) >> 2u] = v157;
      let v160 = v158 + 4u;
      let v161 = v160 >> 2u;
      AO[(v161 * 4u) >> 2u] = 0u;
    }
    break;
  }
  return;
}
