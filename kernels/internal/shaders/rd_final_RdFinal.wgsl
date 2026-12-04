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
  var v65: bool;
  var v168: u32;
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
    let v48 = v47 * v44;
    let v49 = rp[1][0];
    let v50 = v45 + v49;
    let v51 = (v48 >= v50);
    if v51 {
      break;
    }
    let v52 = (v44 > 1u);
    if v52 {
      let v53 = v47 * 4u;
      let v54 = v53 >> 2u;
      let v55 = FO[(v54 * 4u) >> 2u];
      p4 = v55;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v56 = (p6 < v44);
      if !(v56) {
        break;
      }
      let v57 = v48 + p6;
      let v58 = i32(v57);
      let v59 = i32(v45);
      let v60 = v58 - v59;
      let v61 = (v60 < 0i);
      if v61 {
        p7 = v61;
      } else {
        let v62 = i32(v49);
        let v63 = (v60 >= v62);
        p7 = v63;
      }
      if p7 {
        p29 = p5;
        continue;
      }
      let v64 = rp[0][0];
      loop {
        v65 = (v64 == 4u);
        if v65 {
          p8 = 1.0f;
          break;
        }
        let v66 = (v64 == 2u);
        if v66 {
          p8 = bitcast<f32>(const_bits_ff800000);
          break;
        }
        let v67 = (v64 == 3u);
        if v67 {
          p8 = bitcast<f32>(const_bits_7f800000);
          break;
        }
        p8 = 0.0f;
        break;
      }
      p9 = p8;
      p10 = 0u;
      loop {
        let v68 = rp[1][2];
        let v69 = (p10 < v68);
        if !(v69) {
          break;
        }
        let v70 = rp[2][0];
        let v71 = u32(v60);
        let v72 = v71 * v68;
        let v73 = v70 + v72;
        let v74 = v73 + p10;
        let v75 = v74 * 4u;
        let v76 = v75 >> 2u;
        let v77 = FP[(v76 * 4u) >> 2u];
        let v78 = bitcast<f32>(v77);
        loop {
          if v65 {
            let v79 = p9 * v78;
            p28 = v79;
            break;
          }
          let v80 = (v64 == 2u);
          if v80 {
            p24 = v80;
          } else {
            let v81 = (v64 == 3u);
            p24 = v81;
          }
          if p24 {
            let v82 = bitcast<u32>(p9);
            let v83 = v82 & 2139095040u;
            let v84 = (v83 == 2139095040u);
            if v84 {
              let v85 = v82 & 8388607u;
              let v86 = (v85 != 0u);
              p25 = v86;
            } else {
              p25 = v84;
            }
            if p25 {
              p28 = p9;
              break;
            }
            let v87 = v77 & 2139095040u;
            let v88 = (v87 == 2139095040u);
            if v88 {
              let v89 = v77 & 8388607u;
              let v90 = (v89 != 0u);
              p26 = v90;
            } else {
              p26 = v88;
            }
            if p26 {
              p28 = v78;
              break;
            }
            if v80 {
              let v91 = max(p9, v78);
              p27 = v91;
            } else {
              let v92 = min(p9, v78);
              p27 = v92;
            }
            p28 = p27;
            break;
          }
          let v93 = p9 + v78;
          p28 = v93;
          break;
        }
        continuing {
          let v94 = p10 + 1u;
          p9 = p28;
          p10 = v94;
        }
      }
      let v95 = rp[1][1];
      loop {
        let v96 = (v64 == 1u);
        if v96 {
          let v97 = f32(v95);
          let v98 = p9 / v97;
          p11 = v98;
          break;
        }
        let v99 = (v64 == 6u);
        if v99 {
          let v100 = sqrt(p9);
          p11 = v100;
          break;
        }
        let v101 = (v64 == 8u);
        if v101 {
          let v102 = log(p9);
          p11 = v102;
          break;
        }
        p11 = p9;
        break;
      }
      loop {
        if v39 {
          loop {
            let v103 = bitcast<u32>(p11);
            let v104 = v103 >> 16u;
            let v105 = v104 & 32768u;
            let v106 = v103 & 2147483647u;
            let v107 = (v106 > 2139095040u);
            if v107 {
              let v108 = v105 | 32256u;
              p20 = v108;
              break;
            }
            let v109 = (v106 >= 1199566848u);
            if v109 {
              let v110 = v105 | 31744u;
              p20 = v110;
              break;
            }
            let v111 = (v106 < 855638017u);
            if v111 {
              p20 = v105;
              break;
            }
            let v112 = v106 >> 23u;
            let v113 = (v112 < 113u);
            if v113 {
              let v114 = v106 & 8388607u;
              let v115 = v114 | 8388608u;
              let v116 = 126u - v112;
              let v117 = v116 & 31u;
              let v118 = v115 >> v117;
              let v119 = 1u << v117;
              let v120 = v119 - 1u;
              let v121 = v115 & v120;
              let v122 = v116 - 1u;
              let v123 = v122 & 31u;
              let v124 = 1u << v123;
              let v125 = (v121 > v124);
              if v125 {
                p18 = v125;
              } else {
                let v126 = (v121 == v124);
                if v126 {
                  let v127 = v118 & 1u;
                  let v128 = (v127 != 0u);
                  p17 = v128;
                } else {
                  p17 = v126;
                }
                p18 = p17;
              }
              if p18 {
                let v129 = v118 + 1u;
                p19 = v129;
              } else {
                p19 = v118;
              }
              let v130 = v105 | p19;
              p20 = v130;
              break;
            }
            let v131 = v106 & 8388607u;
            let v132 = v112 - 112u;
            let v133 = v132 << 10u;
            let v134 = v131 >> 13u;
            let v135 = v133 | v134;
            let v136 = v131 & 8191u;
            let v137 = (v136 > 4096u);
            if v137 {
              p15 = v137;
            } else {
              let v138 = (v136 == 4096u);
              if v138 {
                let v139 = v135 & 1u;
                let v140 = (v139 != 0u);
                p14 = v140;
              } else {
                p14 = v138;
              }
              p15 = p14;
            }
            if p15 {
              let v141 = v135 + 1u;
              p16 = v141;
            } else {
              p16 = v135;
            }
            let v142 = v105 | p16;
            p20 = v142;
            break;
          }
          p21 = p20;
          break;
        }
        let v143 = (v38 == 2u);
        if v143 {
          loop {
            let v144 = bitcast<u32>(p11);
            let v145 = v144 & 2139095040u;
            let v146 = (v145 == 2139095040u);
            if v146 {
              let v147 = v144 & 8388607u;
              let v148 = (v147 != 0u);
              p12 = v148;
            } else {
              p12 = v146;
            }
            if p12 {
              let v149 = v144 >> 16u;
              let v150 = v149 | 64u;
              let v151 = v150 & 65535u;
              p13 = v151;
              break;
            }
            let v152 = v144 + 32767u;
            let v153 = v144 >> 16u;
            let v154 = v153 & 1u;
            let v155 = v152 + v154;
            let v156 = v155 >> 16u;
            p13 = v156;
            break;
          }
          p21 = p13;
          break;
        }
        let v157 = bitcast<u32>(p11);
        p21 = v157;
        break;
      }
      if v52 {
        let v158 = p3 * 8u;
        let v159 = p6 * v158;
        let v160 = (p3 == 2u);
        if v160 {
          p22 = 65535u;
        } else {
          p22 = 255u;
        }
        let v161 = v159 & 31u;
        let v162 = p22 << v161;
        let v163 = ~v162;
        let v164 = p5 & v163;
        let v165 = p21 << v161;
        let v166 = v165 & v162;
        let v167 = v164 | v166;
        p23 = v167;
      } else {
        p23 = p21;
      }
      p29 = p23;
      continuing {
        v168 = p6 + 1u;
        p5 = p29;
        p6 = v168;
      }
    }
    let v169 = v47 * 4u;
    let v170 = v169 >> 2u;
    FO[(v170 * 4u) >> 2u] = p5;
    break;
  }
  return;
}
