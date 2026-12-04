@group(0) @binding(4) var<uniform> qp: array<vec4<u32>, 3>;
@group(0) @binding(0) var<storage, read_write> QX: array<u32>;
@group(0) @binding(1) var<storage, read_write> QS: array<u32>;
@group(0) @binding(2) var<storage, read_write> QZ: array<u32>;
@group(0) @binding(3) var<storage, read_write> QO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn QtQuant(@builtin(workgroup_id) a_QtQuant_gid: vec3<u32>, @builtin(local_invocation_id) a_QtQuant_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: f32;
  var p6: f32;
  var p7: bool;
  var p8: bool;
  var p9: u32;
  var p10: u32;
  var p11: f32;
  var p12: f32;
  var p13: f32;
  var p14: f32;
  var p15: bool;
  var p16: u32;
  var p17: u32;
  var p18: u32;
  var v64: u32;
  var v75: bool;
  var v160: u32;
  let v18 = a_QtQuant_gid;
  let v19 = a_QtQuant_tid;
  loop {
    let v20 = qp[0][3];
    let v21 = v18[1];
    let v22 = v21 * v20;
    let v23 = v18[0];
    let v24 = v22 + v23;
    let v25 = v24 * 256u;
    let v26 = v19[0];
    let v27 = v25 + v26;
    let v28 = qp[2][1];
    let v29 = v28 / 4u;
    let v30 = v27 + v29;
    let v31 = v30 * 4u;
    let v32 = qp[0][0];
    let v33 = v28 + v32;
    let v34 = (v31 >= v33);
    if v34 {
      break;
    }
    let v35 = v31 >> 2u;
    let v36 = QO[(v35 * 4u) >> 2u];
    p1 = v36;
    p2 = 0u;
    loop {
      let v37 = (p2 < 4u);
      if !(v37) {
        break;
      }
      let v38 = v31 + p2;
      let v39 = i32(v38);
      let v40 = i32(v28);
      let v41 = v39 - v40;
      let v42 = (v41 < 0i);
      if v42 {
        p3 = v42;
      } else {
        let v43 = i32(v32);
        let v44 = (v41 >= v43);
        p3 = v44;
      }
      if p3 {
        p18 = p1;
        continue;
      }
      let v45 = u32(v41);
      loop {
        let v46 = qp[1][2];
        let v47 = (v46 != 0u);
        if v47 {
          let v48 = qp[1][0];
          let v49 = v45 / v48;
          let v50 = qp[1][1];
          let v51 = v49 % v50;
          p4 = v51;
        } else {
          p4 = 0u;
        }
        let v52 = qp[1][3];
        let v53 = (v52 != 0u);
        if v53 {
          let v54 = qp[2][3];
          let v55 = v54 + p4;
          loop {
            let v56 = v55 >> 2u;
            let v57 = v56 * 4u;
            let v58 = v57 >> 2u;
            let v59 = QZ[(v58 * 4u) >> 2u];
            let v60 = v55 & 3u;
            let v61 = v60 * 8u;
            let v62 = v61 & 31u;
            let v63 = v59 >> v62;
            v64 = v63 & 255u;
            break;
          }
          let v65 = qp[0][2];
          let v66 = (v65 == 7u);
          if v66 {
            let v67 = v64 << 24u;
            let v68 = i32(v67);
            let v69 = v68 >> (u32(24i));
            let v70 = f32(v69);
            p5 = v70;
          } else {
            let v71 = f32(v64);
            p5 = v71;
          }
          p6 = p5;
        } else {
          p6 = 0.0f;
        }
        let v72 = qp[0][1];
        let v73 = qp[2][0];
        let v74 = v73 + v45;
        loop {
          v75 = (v72 == 1u);
          if v75 {
            p7 = v75;
          } else {
            let v76 = (v72 == 2u);
            p7 = v76;
          }
          if p7 {
            p9 = 2u;
            break;
          }
          let v77 = (v72 == 6u);
          if v77 {
            p8 = v77;
          } else {
            let v78 = (v72 == 7u);
            p8 = v78;
          }
          if p8 {
            p9 = 1u;
            break;
          }
          let v79 = (v72 == 5u);
          if v79 {
            p9 = 8u;
            break;
          }
          p9 = 4u;
          break;
        }
        loop {
          let v80 = (p9 == 4u);
          if v80 {
            let v81 = v74 * 4u;
            let v82 = v81 >> 2u;
            let v83 = QX[(v82 * 4u) >> 2u];
            p10 = v83;
            break;
          }
          let v84 = (p9 == 2u);
          if v84 {
            let v85 = v74 >> 1u;
            let v86 = v85 * 4u;
            let v87 = v86 >> 2u;
            let v88 = QX[(v87 * 4u) >> 2u];
            let v89 = v74 & 1u;
            let v90 = v89 * 16u;
            let v91 = v90 & 31u;
            let v92 = v88 >> v91;
            let v93 = v92 & 65535u;
            p10 = v93;
            break;
          }
          let v94 = v74 >> 2u;
          let v95 = v94 * 4u;
          let v96 = v95 >> 2u;
          let v97 = QX[(v96 * 4u) >> 2u];
          let v98 = v74 & 3u;
          let v99 = v98 * 8u;
          let v100 = v99 & 31u;
          let v101 = v97 >> v100;
          let v102 = v101 & 255u;
          p10 = v102;
          break;
        }
        loop {
          if v75 {
            loop {
              let v103 = p10 & 32768u;
              let v104 = v103 << 16u;
              let v105 = p10 >> 10u;
              let v106 = v105 & 31u;
              let v107 = p10 & 1023u;
              let v108 = (v106 == 31u);
              if v108 {
                let v109 = v104 | 2139095040u;
                let v110 = v107 << 13u;
                let v111 = v109 | v110;
                let v112 = bitcast<f32>(v111);
                p11 = v112;
                break;
              }
              let v113 = (v106 == 0u);
              if v113 {
                let v114 = (v107 == 0u);
                if v114 {
                  let v115 = bitcast<f32>(v104);
                  p11 = v115;
                  break;
                }
                let v116 = f32(v107);
                let v117 = v116 * 5.9604645E-8f;
                let v118 = bitcast<u32>(v117);
                let v119 = v118 | v104;
                let v120 = bitcast<f32>(v119);
                p11 = v120;
                break;
              }
              let v121 = v106 + 112u;
              let v122 = v121 << 23u;
              let v123 = v104 | v122;
              let v124 = v107 << 13u;
              let v125 = v123 | v124;
              let v126 = bitcast<f32>(v125);
              p11 = v126;
              break;
            }
            p12 = p11;
            break;
          }
          let v127 = (v72 == 2u);
          if v127 {
            let v128 = p10 << 16u;
            let v129 = bitcast<f32>(v128);
            p12 = v129;
            break;
          }
          let v130 = bitcast<f32>(p10);
          p12 = v130;
          break;
        }
        let v131 = qp[2][2];
        let v132 = v131 + p4;
        let v133 = v132 * 4u;
        let v134 = v133 >> 2u;
        let v135 = QS[(v134 * 4u) >> 2u];
        let v136 = bitcast<f32>(v135);
        let v137 = qp[0][2];
        let v138 = (v137 == 7u);
        if v138 {
          p13 = -128.0f;
        } else {
          p13 = 0.0f;
        }
        if v138 {
          p14 = 127.0f;
        } else {
          p14 = 255.0f;
        }
        let v139 = p12 / v136;
        let v140 = round(v139);
        let v141 = v140 + p6;
        let v142 = bitcast<u32>(v141);
        let v143 = v142 & 2139095040u;
        let v144 = (v143 == 2139095040u);
        if v144 {
          let v145 = v142 & 8388607u;
          let v146 = (v145 != 0u);
          p15 = v146;
        } else {
          p15 = v144;
        }
        if p15 {
          if v138 {
            p16 = 128u;
          } else {
            p16 = 0u;
          }
          p17 = p16;
          break;
        }
        let v147 = max(v141, p13);
        let v148 = min(v147, p14);
        let v149 = i32(v148);
        let v150 = u32(v149);
        let v151 = v150 & 255u;
        p17 = v151;
        break;
      }
      let v152 = p2 * 8u;
      let v153 = v152 & 31u;
      let v154 = 255u << v153;
      let v155 = ~v154;
      let v156 = p1 & v155;
      let v157 = p17 << v153;
      let v158 = v157 & v154;
      let v159 = v156 | v158;
      p18 = v159;
      continuing {
        v160 = p2 + 1u;
        p1 = p18;
        p2 = v160;
      }
    }
    QO[(v35 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
