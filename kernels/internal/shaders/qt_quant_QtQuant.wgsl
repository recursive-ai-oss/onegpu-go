var<private> kErfInv: array<f32, 80>;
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
  var v65: u32;
  var v76: bool;
  var v161: u32;
  let v18 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v18;
  let v19 = a_QtQuant_gid;
  let v20 = a_QtQuant_tid;
  loop {
    let v21 = qp[0][3];
    let v22 = v19[1];
    let v23 = v22 * v21;
    let v24 = v19[0];
    let v25 = v23 + v24;
    let v26 = v25 * 256u;
    let v27 = v20[0];
    let v28 = v26 + v27;
    let v29 = qp[2][1];
    let v30 = v29 / 4u;
    let v31 = v28 + v30;
    let v32 = v31 * 4u;
    let v33 = qp[0][0];
    let v34 = v29 + v33;
    let v35 = (v32 >= v34);
    if v35 {
      break;
    }
    let v36 = v32 >> 2u;
    let v37 = QO[(v36 * 4u) >> 2u];
    p1 = v37;
    p2 = 0u;
    loop {
      let v38 = (p2 < 4u);
      if !(v38) {
        break;
      }
      let v39 = v32 + p2;
      let v40 = i32(v39);
      let v41 = i32(v29);
      let v42 = v40 - v41;
      let v43 = (v42 < 0i);
      if v43 {
        p3 = v43;
      } else {
        let v44 = i32(v33);
        let v45 = (v42 >= v44);
        p3 = v45;
      }
      if p3 {
        p18 = p1;
        continue;
      }
      let v46 = u32(v42);
      loop {
        let v47 = qp[1][2];
        let v48 = (v47 != 0u);
        if v48 {
          let v49 = qp[1][0];
          let v50 = v46 / v49;
          let v51 = qp[1][1];
          let v52 = v50 % v51;
          p4 = v52;
        } else {
          p4 = 0u;
        }
        let v53 = qp[1][3];
        let v54 = (v53 != 0u);
        if v54 {
          let v55 = qp[2][3];
          let v56 = v55 + p4;
          loop {
            let v57 = v56 >> 2u;
            let v58 = v57 * 4u;
            let v59 = v58 >> 2u;
            let v60 = QZ[(v59 * 4u) >> 2u];
            let v61 = v56 & 3u;
            let v62 = v61 * 8u;
            let v63 = v62 & 31u;
            let v64 = v60 >> v63;
            v65 = v64 & 255u;
            break;
          }
          let v66 = qp[0][2];
          let v67 = (v66 == 7u);
          if v67 {
            let v68 = v65 << 24u;
            let v69 = i32(v68);
            let v70 = v69 >> (u32(24i));
            let v71 = f32(v70);
            p5 = v71;
          } else {
            let v72 = f32(v65);
            p5 = v72;
          }
          p6 = p5;
        } else {
          p6 = 0.0f;
        }
        let v73 = qp[0][1];
        let v74 = qp[2][0];
        let v75 = v74 + v46;
        loop {
          v76 = (v73 == 1u);
          if v76 {
            p7 = v76;
          } else {
            let v77 = (v73 == 2u);
            p7 = v77;
          }
          if p7 {
            p9 = 2u;
            break;
          }
          let v78 = (v73 == 6u);
          if v78 {
            p8 = v78;
          } else {
            let v79 = (v73 == 7u);
            p8 = v79;
          }
          if p8 {
            p9 = 1u;
            break;
          }
          let v80 = (v73 == 5u);
          if v80 {
            p9 = 8u;
            break;
          }
          p9 = 4u;
          break;
        }
        loop {
          let v81 = (p9 == 4u);
          if v81 {
            let v82 = v75 * 4u;
            let v83 = v82 >> 2u;
            let v84 = QX[(v83 * 4u) >> 2u];
            p10 = v84;
            break;
          }
          let v85 = (p9 == 2u);
          if v85 {
            let v86 = v75 >> 1u;
            let v87 = v86 * 4u;
            let v88 = v87 >> 2u;
            let v89 = QX[(v88 * 4u) >> 2u];
            let v90 = v75 & 1u;
            let v91 = v90 * 16u;
            let v92 = v91 & 31u;
            let v93 = v89 >> v92;
            let v94 = v93 & 65535u;
            p10 = v94;
            break;
          }
          let v95 = v75 >> 2u;
          let v96 = v95 * 4u;
          let v97 = v96 >> 2u;
          let v98 = QX[(v97 * 4u) >> 2u];
          let v99 = v75 & 3u;
          let v100 = v99 * 8u;
          let v101 = v100 & 31u;
          let v102 = v98 >> v101;
          let v103 = v102 & 255u;
          p10 = v103;
          break;
        }
        loop {
          if v76 {
            loop {
              let v104 = p10 & 32768u;
              let v105 = v104 << 16u;
              let v106 = p10 >> 10u;
              let v107 = v106 & 31u;
              let v108 = p10 & 1023u;
              let v109 = (v107 == 31u);
              if v109 {
                let v110 = v105 | 2139095040u;
                let v111 = v108 << 13u;
                let v112 = v110 | v111;
                let v113 = bitcast<f32>(v112);
                p11 = v113;
                break;
              }
              let v114 = (v107 == 0u);
              if v114 {
                let v115 = (v108 == 0u);
                if v115 {
                  let v116 = bitcast<f32>(v105);
                  p11 = v116;
                  break;
                }
                let v117 = f32(v108);
                let v118 = v117 * 5.9604645E-8f;
                let v119 = bitcast<u32>(v118);
                let v120 = v119 | v105;
                let v121 = bitcast<f32>(v120);
                p11 = v121;
                break;
              }
              let v122 = v107 + 112u;
              let v123 = v122 << 23u;
              let v124 = v105 | v123;
              let v125 = v108 << 13u;
              let v126 = v124 | v125;
              let v127 = bitcast<f32>(v126);
              p11 = v127;
              break;
            }
            p12 = p11;
            break;
          }
          let v128 = (v73 == 2u);
          if v128 {
            let v129 = p10 << 16u;
            let v130 = bitcast<f32>(v129);
            p12 = v130;
            break;
          }
          let v131 = bitcast<f32>(p10);
          p12 = v131;
          break;
        }
        let v132 = qp[2][2];
        let v133 = v132 + p4;
        let v134 = v133 * 4u;
        let v135 = v134 >> 2u;
        let v136 = QS[(v135 * 4u) >> 2u];
        let v137 = bitcast<f32>(v136);
        let v138 = qp[0][2];
        let v139 = (v138 == 7u);
        if v139 {
          p13 = -128.0f;
        } else {
          p13 = 0.0f;
        }
        if v139 {
          p14 = 127.0f;
        } else {
          p14 = 255.0f;
        }
        let v140 = p12 / v137;
        let v141 = round(v140);
        let v142 = v141 + p6;
        let v143 = bitcast<u32>(v142);
        let v144 = v143 & 2139095040u;
        let v145 = (v144 == 2139095040u);
        if v145 {
          let v146 = v143 & 8388607u;
          let v147 = (v146 != 0u);
          p15 = v147;
        } else {
          p15 = v145;
        }
        if p15 {
          if v139 {
            p16 = 128u;
          } else {
            p16 = 0u;
          }
          p17 = p16;
          break;
        }
        let v148 = max(v142, p13);
        let v149 = min(v148, p14);
        let v150 = i32(v149);
        let v151 = u32(v150);
        let v152 = v151 & 255u;
        p17 = v152;
        break;
      }
      let v153 = p2 * 8u;
      let v154 = v153 & 31u;
      let v155 = 255u << v154;
      let v156 = ~v155;
      let v157 = p1 & v156;
      let v158 = p17 << v154;
      let v159 = v158 & v155;
      let v160 = v157 | v159;
      p18 = v160;
      continuing {
        v161 = p2 + 1u;
        p1 = p18;
        p2 = v161;
      }
    }
    QO[(v36 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
