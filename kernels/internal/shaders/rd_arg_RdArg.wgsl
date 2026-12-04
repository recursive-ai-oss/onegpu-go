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
  var v48: bool;
  let v27 = a_RdArg_gid;
  let v28 = a_RdArg_tid;
  let v29 = v27[1];
  let v30 = ap[1][3];
  let v31 = v29 * v30;
  let v32 = v27[0];
  let v33 = v31 + v32;
  let v34 = v28[0];
  let v35 = ap[0][2];
  let v36 = ap[1][2];
  let v37 = v33 / v36;
  let v38 = ap[1][1];
  let v39 = v37 * v38;
  let v40 = v39 * v36;
  let v41 = v35 + v40;
  let v42 = v33 % v36;
  let v43 = v41 + v42;
  p1 = 0.0f;
  p2 = 4294967295u;
  p3 = v34;
  loop {
    let v44 = (p3 < v38);
    if !(v44) {
      break;
    }
    let v45 = ap[0][1];
    let v46 = p3 * v36;
    let v47 = v43 + v46;
    loop {
      v48 = (v45 == 1u);
      if v48 {
        p13 = v48;
      } else {
        let v49 = (v45 == 2u);
        p13 = v49;
      }
      if p13 {
        p15 = 2u;
        break;
      }
      let v50 = (v45 == 6u);
      if v50 {
        p14 = v50;
      } else {
        let v51 = (v45 == 7u);
        p14 = v51;
      }
      if p14 {
        p15 = 1u;
        break;
      }
      let v52 = (v45 == 5u);
      if v52 {
        p15 = 8u;
        break;
      }
      p15 = 4u;
      break;
    }
    loop {
      let v53 = (p15 == 4u);
      if v53 {
        let v54 = v47 * 4u;
        let v55 = v54 >> 2u;
        let v56 = AX[(v55 * 4u) >> 2u];
        p16 = v56;
        break;
      }
      let v57 = (p15 == 2u);
      if v57 {
        let v58 = v47 >> 1u;
        let v59 = v58 * 4u;
        let v60 = v59 >> 2u;
        let v61 = AX[(v60 * 4u) >> 2u];
        let v62 = v47 & 1u;
        let v63 = v62 * 16u;
        let v64 = v63 & 31u;
        let v65 = v61 >> v64;
        let v66 = v65 & 65535u;
        p16 = v66;
        break;
      }
      let v67 = v47 >> 2u;
      let v68 = v67 * 4u;
      let v69 = v68 >> 2u;
      let v70 = AX[(v69 * 4u) >> 2u];
      let v71 = v47 & 3u;
      let v72 = v71 * 8u;
      let v73 = v72 & 31u;
      let v74 = v70 >> v73;
      let v75 = v74 & 255u;
      p16 = v75;
      break;
    }
    loop {
      if v48 {
        loop {
          let v76 = p16 & 32768u;
          let v77 = v76 << 16u;
          let v78 = p16 >> 10u;
          let v79 = v78 & 31u;
          let v80 = p16 & 1023u;
          let v81 = (v79 == 31u);
          if v81 {
            let v82 = v77 | 2139095040u;
            let v83 = v80 << 13u;
            let v84 = v82 | v83;
            let v85 = bitcast<f32>(v84);
            p17 = v85;
            break;
          }
          let v86 = (v79 == 0u);
          if v86 {
            let v87 = (v80 == 0u);
            if v87 {
              let v88 = bitcast<f32>(v77);
              p17 = v88;
              break;
            }
            let v89 = f32(v80);
            let v90 = v89 * 5.9604645E-8f;
            let v91 = bitcast<u32>(v90);
            let v92 = v91 | v77;
            let v93 = bitcast<f32>(v92);
            p17 = v93;
            break;
          }
          let v94 = v79 + 112u;
          let v95 = v94 << 23u;
          let v96 = v77 | v95;
          let v97 = v80 << 13u;
          let v98 = v96 | v97;
          let v99 = bitcast<f32>(v98);
          p17 = v99;
          break;
        }
        p18 = p17;
        break;
      }
      let v100 = (v45 == 2u);
      if v100 {
        let v101 = p16 << 16u;
        let v102 = bitcast<f32>(v101);
        p18 = v102;
        break;
      }
      let v103 = bitcast<f32>(p16);
      p18 = v103;
      break;
    }
    let v104 = (p2 == 4294967295u);
    if v104 {
      p25 = v104;
    } else {
      loop {
        let v105 = bitcast<u32>(p18);
        let v106 = v105 & 2139095040u;
        let v107 = (v106 == 2139095040u);
        if v107 {
          let v108 = v105 & 8388607u;
          let v109 = (v108 != 0u);
          p19 = v109;
        } else {
          p19 = v107;
        }
        let v110 = bitcast<u32>(p1);
        let v111 = v110 & 2139095040u;
        let v112 = (v111 == 2139095040u);
        if v112 {
          let v113 = v110 & 8388607u;
          let v114 = (v113 != 0u);
          p20 = v114;
        } else {
          p20 = v112;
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
            let v115 = (p3 < p2);
            p24 = v115;
            break;
          }
          p24 = p19;
          break;
        }
        let v116 = (p18 == p1);
        if v116 {
          let v117 = (p3 < p2);
          p24 = v117;
          break;
        }
        let v118 = ap[0][0];
        let v119 = (v118 != 0u);
        if v119 {
          let v120 = (p18 > p1);
          p22 = v120;
        } else {
          let v121 = (p18 < p1);
          p22 = v121;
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
      let v122 = p3 + 256u;
      p1 = p26;
      p2 = p27;
      p3 = v122;
    }
  }
  ash[v34] = p1;
  aidx[v34] = p2;
  workgroupBarrier();
  p4 = 128u;
  loop {
    let v123 = (p4 > 0u);
    if !(v123) {
      break;
    }
    let v124 = (v34 < p4);
    if v124 {
      let v125 = v34 + p4;
      let v126 = aidx[v125];
      let v127 = (v126 != 4294967295u);
      if v127 {
        let v128 = aidx[v34];
        let v129 = (v128 == 4294967295u);
        if v129 {
          p11 = v129;
        } else {
          let v130 = ash[v125];
          let v131 = ash[v34];
          let v132 = aidx[v34];
          loop {
            let v133 = bitcast<u32>(v130);
            let v134 = v133 & 2139095040u;
            let v135 = (v134 == 2139095040u);
            if v135 {
              let v136 = v133 & 8388607u;
              let v137 = (v136 != 0u);
              p5 = v137;
            } else {
              p5 = v135;
            }
            let v138 = bitcast<u32>(v131);
            let v139 = v138 & 2139095040u;
            let v140 = (v139 == 2139095040u);
            if v140 {
              let v141 = v138 & 8388607u;
              let v142 = (v141 != 0u);
              p6 = v142;
            } else {
              p6 = v140;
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
                let v143 = (v126 < v132);
                p10 = v143;
                break;
              }
              p10 = p5;
              break;
            }
            let v144 = (v130 == v131);
            if v144 {
              let v145 = (v126 < v132);
              p10 = v145;
              break;
            }
            let v146 = ap[0][0];
            let v147 = (v146 != 0u);
            if v147 {
              let v148 = (v130 > v131);
              p8 = v148;
            } else {
              let v149 = (v130 < v131);
              p8 = v149;
            }
            p10 = p8;
            break;
          }
          p11 = p10;
        }
        p12 = p11;
      } else {
        p12 = v127;
      }
      if p12 {
        let v150 = ash[v125];
        ash[v34] = v150;
        aidx[v34] = v126;
      }
    }
    workgroupBarrier();
    continuing {
      let v151 = p4 >> 1u;
      p4 = v151;
    }
  }
  let v152 = (v34 == 0u);
  if v152 {
    let v153 = ap[0][3];
    let v154 = v153 + v33;
    let v155 = aidx[0];
    let v156 = v154 * 8u;
    let v157 = v156 >> 2u;
    AO[(v157 * 4u) >> 2u] = v155;
    let v158 = v156 + 4u;
    let v159 = v158 >> 2u;
    AO[(v159 * 4u) >> 2u] = 0u;
  }
  return;
}
