var<private> kErfInv: array<f32, 80>;
@group(0) @binding(6) var<uniform> ip: array<vec4<u32>, 2>;
@group(0) @binding(0) var<storage, read_write> IH: array<u32>;
@group(0) @binding(1) var<storage, read_write> IC: array<u32>;
@group(0) @binding(5) var<storage, read_write> IS: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn RcInit(@builtin(workgroup_id) a_RcInit_gid: vec3<u32>, @builtin(local_invocation_id) a_RcInit_tid: vec3<u32>) {
  var p1: u32;
  var p2: bool;
  var p3: bool;
  var p4: u32;
  var p5: u32;
  var p6: f32;
  var p7: f32;
  var p8: f32;
  var p9: bool;
  var p10: bool;
  var p11: u32;
  var p12: u32;
  var p13: f32;
  var p14: f32;
  var p15: f32;
  var v49: bool;
  var v109: bool;
  let v15 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v15;
  let v16 = a_RcInit_gid;
  let v17 = a_RcInit_tid;
  loop {
    let v18 = v16[1];
    let v19 = ip[1][3];
    let v20 = v18 * v19;
    let v21 = v16[0];
    let v22 = v20 + v21;
    let v23 = v22 * 256u;
    let v24 = v17[0];
    let v25 = v23 + v24;
    let v26 = ip[0][1];
    let v27 = ip[0][2];
    let v28 = v26 * v27;
    let v29 = ip[0][3];
    let v30 = v28 * v29;
    let v31 = (v25 >= v30);
    if v31 {
      break;
    }
    let v32 = v25 % v29;
    let v33 = v25 / v29;
    let v34 = v33 % v27;
    let v35 = v33 / v27;
    let v36 = ip[0][0];
    let v37 = v36 & 4u;
    let v38 = (v37 != 0u);
    if v38 {
      let v39 = v34 * v26;
      let v40 = v39 + v35;
      let v41 = v40 * v29;
      let v42 = v41 + v32;
      p1 = v42;
    } else {
      p1 = v25;
    }
    let v43 = v36 >> 8u;
    let v44 = v43 & 3u;
    let v45 = v36 & 1u;
    let v46 = (v45 != 0u);
    if v46 {
      let v47 = ip[1][0];
      let v48 = v47 + p1;
      loop {
        v49 = (v44 == 1u);
        if v49 {
          p2 = v49;
        } else {
          let v50 = (v44 == 2u);
          p2 = v50;
        }
        if p2 {
          p4 = 2u;
          break;
        }
        let v51 = (v44 == 6u);
        if v51 {
          p3 = v51;
        } else {
          let v52 = (v44 == 7u);
          p3 = v52;
        }
        if p3 {
          p4 = 1u;
          break;
        }
        let v53 = (v44 == 5u);
        if v53 {
          p4 = 8u;
          break;
        }
        p4 = 4u;
        break;
      }
      loop {
        let v54 = (p4 == 4u);
        if v54 {
          let v55 = v48 * 4u;
          let v56 = v55 >> 2u;
          let v57 = IH[(v56 * 4u) >> 2u];
          p5 = v57;
          break;
        }
        let v58 = (p4 == 2u);
        if v58 {
          let v59 = v48 >> 1u;
          let v60 = v59 * 4u;
          let v61 = v60 >> 2u;
          let v62 = IH[(v61 * 4u) >> 2u];
          let v63 = v48 & 1u;
          let v64 = v63 * 16u;
          let v65 = v64 & 31u;
          let v66 = v62 >> v65;
          let v67 = v66 & 65535u;
          p5 = v67;
          break;
        }
        let v68 = v48 >> 2u;
        let v69 = v68 * 4u;
        let v70 = v69 >> 2u;
        let v71 = IH[(v70 * 4u) >> 2u];
        let v72 = v48 & 3u;
        let v73 = v72 * 8u;
        let v74 = v73 & 31u;
        let v75 = v71 >> v74;
        let v76 = v75 & 255u;
        p5 = v76;
        break;
      }
      loop {
        if v49 {
          loop {
            let v77 = p5 & 32768u;
            let v78 = v77 << 16u;
            let v79 = p5 >> 10u;
            let v80 = v79 & 31u;
            let v81 = p5 & 1023u;
            let v82 = (v80 == 31u);
            if v82 {
              let v83 = v78 | 2139095040u;
              let v84 = v81 << 13u;
              let v85 = v83 | v84;
              let v86 = bitcast<f32>(v85);
              p6 = v86;
              break;
            }
            let v87 = (v80 == 0u);
            if v87 {
              let v88 = (v81 == 0u);
              if v88 {
                let v89 = bitcast<f32>(v78);
                p6 = v89;
                break;
              }
              let v90 = f32(v81);
              let v91 = v90 * 5.9604645E-8f;
              let v92 = bitcast<u32>(v91);
              let v93 = v92 | v78;
              let v94 = bitcast<f32>(v93);
              p6 = v94;
              break;
            }
            let v95 = v80 + 112u;
            let v96 = v95 << 23u;
            let v97 = v78 | v96;
            let v98 = v81 << 13u;
            let v99 = v97 | v98;
            let v100 = bitcast<f32>(v99);
            p6 = v100;
            break;
          }
          p7 = p6;
          break;
        }
        let v101 = (v44 == 2u);
        if v101 {
          let v102 = p5 << 16u;
          let v103 = bitcast<f32>(v102);
          p7 = v103;
          break;
        }
        let v104 = bitcast<f32>(p5);
        p7 = v104;
        break;
      }
      p8 = p7;
    } else {
      p8 = 0.0f;
    }
    let v105 = v36 & 2u;
    let v106 = (v105 != 0u);
    if v106 {
      let v107 = ip[1][1];
      let v108 = v107 + p1;
      loop {
        v109 = (v44 == 1u);
        if v109 {
          p9 = v109;
        } else {
          let v110 = (v44 == 2u);
          p9 = v110;
        }
        if p9 {
          p11 = 2u;
          break;
        }
        let v111 = (v44 == 6u);
        if v111 {
          p10 = v111;
        } else {
          let v112 = (v44 == 7u);
          p10 = v112;
        }
        if p10 {
          p11 = 1u;
          break;
        }
        let v113 = (v44 == 5u);
        if v113 {
          p11 = 8u;
          break;
        }
        p11 = 4u;
        break;
      }
      loop {
        let v114 = (p11 == 4u);
        if v114 {
          let v115 = v108 * 4u;
          let v116 = v115 >> 2u;
          let v117 = IC[(v116 * 4u) >> 2u];
          p12 = v117;
          break;
        }
        let v118 = (p11 == 2u);
        if v118 {
          let v119 = v108 >> 1u;
          let v120 = v119 * 4u;
          let v121 = v120 >> 2u;
          let v122 = IC[(v121 * 4u) >> 2u];
          let v123 = v108 & 1u;
          let v124 = v123 * 16u;
          let v125 = v124 & 31u;
          let v126 = v122 >> v125;
          let v127 = v126 & 65535u;
          p12 = v127;
          break;
        }
        let v128 = v108 >> 2u;
        let v129 = v128 * 4u;
        let v130 = v129 >> 2u;
        let v131 = IC[(v130 * 4u) >> 2u];
        let v132 = v108 & 3u;
        let v133 = v132 * 8u;
        let v134 = v133 & 31u;
        let v135 = v131 >> v134;
        let v136 = v135 & 255u;
        p12 = v136;
        break;
      }
      loop {
        if v109 {
          loop {
            let v137 = p12 & 32768u;
            let v138 = v137 << 16u;
            let v139 = p12 >> 10u;
            let v140 = v139 & 31u;
            let v141 = p12 & 1023u;
            let v142 = (v140 == 31u);
            if v142 {
              let v143 = v138 | 2139095040u;
              let v144 = v141 << 13u;
              let v145 = v143 | v144;
              let v146 = bitcast<f32>(v145);
              p13 = v146;
              break;
            }
            let v147 = (v140 == 0u);
            if v147 {
              let v148 = (v141 == 0u);
              if v148 {
                let v149 = bitcast<f32>(v138);
                p13 = v149;
                break;
              }
              let v150 = f32(v141);
              let v151 = v150 * 5.9604645E-8f;
              let v152 = bitcast<u32>(v151);
              let v153 = v152 | v138;
              let v154 = bitcast<f32>(v153);
              p13 = v154;
              break;
            }
            let v155 = v140 + 112u;
            let v156 = v155 << 23u;
            let v157 = v138 | v156;
            let v158 = v141 << 13u;
            let v159 = v157 | v158;
            let v160 = bitcast<f32>(v159);
            p13 = v160;
            break;
          }
          p14 = p13;
          break;
        }
        let v161 = (v44 == 2u);
        if v161 {
          let v162 = p12 << 16u;
          let v163 = bitcast<f32>(v162);
          p14 = v163;
          break;
        }
        let v164 = bitcast<f32>(p12);
        p14 = v164;
        break;
      }
      p15 = p14;
    } else {
      p15 = 0.0f;
    }
    let v165 = ip[1][2];
    let v166 = v165 + v25;
    let v167 = v166 * 4u;
    let v168 = v167 >> 2u;
    let v169 = bitcast<u32>(p8);
    IS[(v168 * 4u) >> 2u] = v169;
    let v170 = v165 + v30;
    let v171 = v170 + v25;
    let v172 = v171 * 4u;
    let v173 = v172 >> 2u;
    let v174 = bitcast<u32>(p15);
    IS[(v173 * 4u) >> 2u] = v174;
    break;
  }
  return;
}
