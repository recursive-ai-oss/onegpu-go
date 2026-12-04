var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> cp: array<vec4<u32>, 5>;
@group(0) @binding(0) var<storage, read_write> CX: array<u32>;
@group(0) @binding(2) var<storage, read_write> CO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn MvCopy(@builtin(workgroup_id) a_MvCopy_gid: vec3<u32>, @builtin(local_invocation_id) a_MvCopy_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: u32;
  var p4: bool;
  var p5: u32;
  var p6: i32;
  var p7: i32;
  var p8: u32;
  var p9: u32;
  var p10: u32;
  var p11: u32;
  var p12: u32;
  var p13: i32;
  var p14: i32;
  var v127: u32;
  let v14 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v14;
  let v15 = a_MvCopy_gid;
  let v16 = a_MvCopy_tid;
  loop {
    let v17 = cp[0][3];
    let v18 = (v17 == 8u);
    if v18 {
      let v19 = cp[1][0];
      let v20 = v15[1];
      let v21 = v20 * v19;
      let v22 = v15[0];
      let v23 = v21 + v22;
      let v24 = v23 * 256u;
      let v25 = v16[0];
      let v26 = v24 + v25;
      let v27 = cp[0][0];
      let v28 = (v26 >= v27);
      if v28 {
        break;
      }
      let v29 = cp[0][2];
      let v30 = v29 + v26;
      let v31 = cp[0][1];
      let v32 = i32(v31);
      p12 = v26;
      p13 = v32;
      p14 = 5i;
      loop {
        let v33 = (p14 >= 0i);
        if !(v33) {
          break;
        }
        let v34 = cp[((u32(p14)) * 4u + 32u) >> 4u][(((u32(p14)) * 4u + 32u) >> 2u) & 3u];
        let v35 = p12 % v34;
        let v36 = p12 / v34;
        let v37 = i32(v35);
        let v38 = bitcast<i32>(cp[((u32(p14)) * 4u + 56u) >> 4u][(((u32(p14)) * 4u + 56u) >> 2u) & 3u]);
        let v39 = v37 * v38;
        let v40 = p13 + v39;
        continuing {
          let v41 = p14 - 1i;
          p12 = v36;
          p13 = v40;
          p14 = v41;
        }
      }
      let v42 = u32(p13);
      let v43 = v42 * 8u;
      let v44 = v43 >> 2u;
      let v45 = CX[(v44 * 4u) >> 2u];
      let v46 = v43 + 4u;
      let v47 = v46 >> 2u;
      let v48 = CX[(v47 * 4u) >> 2u];
      let v49 = v30 * 8u;
      let v50 = v49 >> 2u;
      CO[(v50 * 4u) >> 2u] = v45;
      let v51 = v49 + 4u;
      let v52 = v51 >> 2u;
      CO[(v52 * 4u) >> 2u] = v48;
      break;
    }
    let v53 = 4u / v17;
    let v54 = cp[1][0];
    let v55 = v15[1];
    let v56 = v55 * v54;
    let v57 = v15[0];
    let v58 = v56 + v57;
    let v59 = v58 * 256u;
    let v60 = v16[0];
    let v61 = v59 + v60;
    let v62 = cp[0][2];
    let v63 = v62 / v53;
    let v64 = v61 + v63;
    let v65 = v64 * v53;
    let v66 = cp[0][0];
    let v67 = v62 + v66;
    let v68 = (v65 >= v67);
    if v68 {
      break;
    }
    let v69 = (v53 > 1u);
    if v69 {
      let v70 = v64 * 4u;
      let v71 = v70 >> 2u;
      let v72 = CO[(v71 * 4u) >> 2u];
      p1 = v72;
    } else {
      p1 = 0u;
    }
    p2 = p1;
    p3 = 0u;
    loop {
      let v73 = (p3 < v53);
      if !(v73) {
        break;
      }
      let v74 = v65 + p3;
      let v75 = i32(v74);
      let v76 = i32(v62);
      let v77 = v75 - v76;
      let v78 = (v77 < 0i);
      if v78 {
        p4 = v78;
      } else {
        let v79 = i32(v66);
        let v80 = (v77 >= v79);
        p4 = v80;
      }
      if p4 {
        p11 = p2;
        continue;
      }
      let v81 = u32(v77);
      let v82 = cp[0][1];
      let v83 = i32(v82);
      p5 = v81;
      p6 = v83;
      p7 = 5i;
      loop {
        let v84 = (p7 >= 0i);
        if !(v84) {
          break;
        }
        let v85 = cp[((u32(p7)) * 4u + 32u) >> 4u][(((u32(p7)) * 4u + 32u) >> 2u) & 3u];
        let v86 = p5 % v85;
        let v87 = p5 / v85;
        let v88 = i32(v86);
        let v89 = bitcast<i32>(cp[((u32(p7)) * 4u + 56u) >> 4u][(((u32(p7)) * 4u + 56u) >> 2u) & 3u]);
        let v90 = v88 * v89;
        let v91 = p6 + v90;
        continuing {
          let v92 = p7 - 1i;
          p5 = v87;
          p6 = v91;
          p7 = v92;
        }
      }
      let v93 = u32(p6);
      loop {
        let v94 = (v17 == 4u);
        if v94 {
          let v95 = v93 * 4u;
          let v96 = v95 >> 2u;
          let v97 = CX[(v96 * 4u) >> 2u];
          p8 = v97;
          break;
        }
        let v98 = (v17 == 2u);
        if v98 {
          let v99 = v93 >> 1u;
          let v100 = v99 * 4u;
          let v101 = v100 >> 2u;
          let v102 = CX[(v101 * 4u) >> 2u];
          let v103 = v93 & 1u;
          let v104 = v103 * 16u;
          let v105 = v104 & 31u;
          let v106 = v102 >> v105;
          let v107 = v106 & 65535u;
          p8 = v107;
          break;
        }
        let v108 = v93 >> 2u;
        let v109 = v108 * 4u;
        let v110 = v109 >> 2u;
        let v111 = CX[(v110 * 4u) >> 2u];
        let v112 = v93 & 3u;
        let v113 = v112 * 8u;
        let v114 = v113 & 31u;
        let v115 = v111 >> v114;
        let v116 = v115 & 255u;
        p8 = v116;
        break;
      }
      if v69 {
        let v117 = v17 * 8u;
        let v118 = p3 * v117;
        let v119 = (v17 == 2u);
        if v119 {
          p9 = 65535u;
        } else {
          p9 = 255u;
        }
        let v120 = v118 & 31u;
        let v121 = p9 << v120;
        let v122 = ~v121;
        let v123 = p2 & v122;
        let v124 = p8 << v120;
        let v125 = v124 & v121;
        let v126 = v123 | v125;
        p10 = v126;
      } else {
        p10 = p8;
      }
      p11 = p10;
      continuing {
        v127 = p3 + 1u;
        p2 = p11;
        p3 = v127;
      }
    }
    let v128 = v64 * 4u;
    let v129 = v128 >> 2u;
    CO[(v129 * 4u) >> 2u] = p2;
    break;
  }
  return;
}
