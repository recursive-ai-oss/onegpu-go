var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7f800000: u32 = 0x7f800000u;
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
  var v39: bool;
  var v63: bool;
  var v166: u32;
  let v29 = a_RdFinal_gid;
  let v30 = a_RdFinal_tid;
  loop {
    let v31 = v29[1];
    let v32 = rp[2][1];
    let v33 = v31 * v32;
    let v34 = v29[0];
    let v35 = v33 + v34;
    let v36 = v30[0];
    let v37 = (v36 != 0u);
    if v37 {
      break;
    }
    let v38 = rp[0][1];
    loop {
      v39 = (v38 == 1u);
      if v39 {
        p1 = v39;
      } else {
        let v40 = (v38 == 2u);
        p1 = v40;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v41 = (v38 == 6u);
      if v41 {
        p2 = v41;
      } else {
        let v42 = (v38 == 7u);
        p2 = v42;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v43 = (v38 == 5u);
      if v43 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v44 = 4u / p3;
    let v45 = rp[0][3];
    let v46 = v45 / v44;
    let v47 = v35 + v46;
    let v48 = (v44 > 1u);
    if v48 {
      let v49 = v47 * 4u;
      let v50 = v49 >> 2u;
      let v51 = FO[(v50 * 4u) >> 2u];
      p4 = v51;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v52 = (p6 < v44);
      if !(v52) {
        break;
      }
      let v53 = v47 * v44;
      let v54 = v53 + p6;
      let v55 = i32(v54);
      let v56 = i32(v45);
      let v57 = v55 - v56;
      let v58 = (v57 < 0i);
      if v58 {
        p7 = v58;
      } else {
        let v59 = rp[1][0];
        let v60 = i32(v59);
        let v61 = (v57 >= v60);
        p7 = v61;
      }
      if p7 {
        p29 = p5;
        continue;
      }
      let v62 = rp[0][0];
      loop {
        v63 = (v62 == 4u);
        if v63 {
          p8 = 1.0f;
          break;
        }
        let v64 = (v62 == 2u);
        if v64 {
          p8 = bitcast<f32>(const_bits_ff800000);
          break;
        }
        let v65 = (v62 == 3u);
        if v65 {
          p8 = bitcast<f32>(const_bits_7f800000);
          break;
        }
        p8 = 0.0f;
        break;
      }
      p9 = p8;
      p10 = 0u;
      loop {
        let v66 = rp[1][2];
        let v67 = (p10 < v66);
        if !(v67) {
          break;
        }
        let v68 = rp[2][0];
        let v69 = u32(v57);
        let v70 = v69 * v66;
        let v71 = v68 + v70;
        let v72 = v71 + p10;
        let v73 = v72 * 4u;
        let v74 = v73 >> 2u;
        let v75 = FP[(v74 * 4u) >> 2u];
        let v76 = bitcast<f32>(v75);
        loop {
          if v63 {
            let v77 = p9 * v76;
            p28 = v77;
            break;
          }
          let v78 = (v62 == 2u);
          if v78 {
            p24 = v78;
          } else {
            let v79 = (v62 == 3u);
            p24 = v79;
          }
          if p24 {
            let v80 = bitcast<u32>(p9);
            let v81 = v80 & 2139095040u;
            let v82 = (v81 == 2139095040u);
            if v82 {
              let v83 = v80 & 8388607u;
              let v84 = (v83 != 0u);
              p25 = v84;
            } else {
              p25 = v82;
            }
            if p25 {
              p28 = p9;
              break;
            }
            let v85 = v75 & 2139095040u;
            let v86 = (v85 == 2139095040u);
            if v86 {
              let v87 = v75 & 8388607u;
              let v88 = (v87 != 0u);
              p26 = v88;
            } else {
              p26 = v86;
            }
            if p26 {
              p28 = v76;
              break;
            }
            if v78 {
              let v89 = max(p9, v76);
              p27 = v89;
            } else {
              let v90 = min(p9, v76);
              p27 = v90;
            }
            p28 = p27;
            break;
          }
          let v91 = p9 + v76;
          p28 = v91;
          break;
        }
        continuing {
          let v92 = p10 + 1u;
          p9 = p28;
          p10 = v92;
        }
      }
      let v93 = rp[1][1];
      loop {
        let v94 = (v62 == 1u);
        if v94 {
          let v95 = f32(v93);
          let v96 = p9 / v95;
          p11 = v96;
          break;
        }
        let v97 = (v62 == 6u);
        if v97 {
          let v98 = sqrt(p9);
          p11 = v98;
          break;
        }
        let v99 = (v62 == 8u);
        if v99 {
          let v100 = log(p9);
          p11 = v100;
          break;
        }
        p11 = p9;
        break;
      }
      loop {
        if v39 {
          loop {
            let v101 = bitcast<u32>(p11);
            let v102 = v101 >> 16u;
            let v103 = v102 & 32768u;
            let v104 = v101 & 2147483647u;
            let v105 = (v104 > 2139095040u);
            if v105 {
              let v106 = v103 | 32256u;
              p20 = v106;
              break;
            }
            let v107 = (v104 >= 1199566848u);
            if v107 {
              let v108 = v103 | 31744u;
              p20 = v108;
              break;
            }
            let v109 = (v104 < 855638017u);
            if v109 {
              p20 = v103;
              break;
            }
            let v110 = v104 >> 23u;
            let v111 = (v110 < 113u);
            if v111 {
              let v112 = v104 & 8388607u;
              let v113 = v112 | 8388608u;
              let v114 = 126u - v110;
              let v115 = v114 & 31u;
              let v116 = v113 >> v115;
              let v117 = 1u << v115;
              let v118 = v117 - 1u;
              let v119 = v113 & v118;
              let v120 = v114 - 1u;
              let v121 = v120 & 31u;
              let v122 = 1u << v121;
              let v123 = (v119 > v122);
              if v123 {
                p18 = v123;
              } else {
                let v124 = (v119 == v122);
                if v124 {
                  let v125 = v116 & 1u;
                  let v126 = (v125 != 0u);
                  p17 = v126;
                } else {
                  p17 = v124;
                }
                p18 = p17;
              }
              if p18 {
                let v127 = v116 + 1u;
                p19 = v127;
              } else {
                p19 = v116;
              }
              let v128 = v103 | p19;
              p20 = v128;
              break;
            }
            let v129 = v104 & 8388607u;
            let v130 = v110 - 112u;
            let v131 = v130 << 10u;
            let v132 = v129 >> 13u;
            let v133 = v131 | v132;
            let v134 = v129 & 8191u;
            let v135 = (v134 > 4096u);
            if v135 {
              p15 = v135;
            } else {
              let v136 = (v134 == 4096u);
              if v136 {
                let v137 = v133 & 1u;
                let v138 = (v137 != 0u);
                p14 = v138;
              } else {
                p14 = v136;
              }
              p15 = p14;
            }
            if p15 {
              let v139 = v133 + 1u;
              p16 = v139;
            } else {
              p16 = v133;
            }
            let v140 = v103 | p16;
            p20 = v140;
            break;
          }
          p21 = p20;
          break;
        }
        let v141 = (v38 == 2u);
        if v141 {
          loop {
            let v142 = bitcast<u32>(p11);
            let v143 = v142 & 2139095040u;
            let v144 = (v143 == 2139095040u);
            if v144 {
              let v145 = v142 & 8388607u;
              let v146 = (v145 != 0u);
              p12 = v146;
            } else {
              p12 = v144;
            }
            if p12 {
              let v147 = v142 >> 16u;
              let v148 = v147 | 64u;
              let v149 = v148 & 65535u;
              p13 = v149;
              break;
            }
            let v150 = v142 + 32767u;
            let v151 = v142 >> 16u;
            let v152 = v151 & 1u;
            let v153 = v150 + v152;
            let v154 = v153 >> 16u;
            p13 = v154;
            break;
          }
          p21 = p13;
          break;
        }
        let v155 = bitcast<u32>(p11);
        p21 = v155;
        break;
      }
      if v48 {
        let v156 = p3 * 8u;
        let v157 = p6 * v156;
        let v158 = (p3 == 2u);
        if v158 {
          p22 = 65535u;
        } else {
          p22 = 255u;
        }
        let v159 = v157 & 31u;
        let v160 = p22 << v159;
        let v161 = ~v160;
        let v162 = p5 & v161;
        let v163 = p21 << v159;
        let v164 = v163 & v160;
        let v165 = v162 | v164;
        p23 = v165;
      } else {
        p23 = p21;
      }
      p29 = p23;
      continuing {
        v166 = p6 + 1u;
        p5 = p29;
        p6 = v166;
      }
    }
    let v167 = v47 * 4u;
    let v168 = v167 >> 2u;
    FO[(v168 * 4u) >> 2u] = p5;
    break;
  }
  return;
}
