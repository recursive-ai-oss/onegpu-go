var<private> kErfInv: array<f32, 80>;
@group(0) @binding(1) var<uniform> sp: array<vec4<u32>, 1>;
@group(0) @binding(0) var<storage, read_write> ST: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn ScScanApply(@builtin(workgroup_id) a_ScScanApply_gid: vec3<u32>, @builtin(local_invocation_id) a_ScScanApply_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: u32;
  var p4: u32;
  let v4 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v4;
  let v5 = a_ScScanApply_gid;
  let v6 = a_ScScanApply_tid;
  let v7 = v6[0];
  let v8 = v5[0];
  let v9 = sp[0][0];
  let v10 = v9 + 15u;
  let v11 = v10 / 16u;
  let v12 = v8 * v11;
  let v13 = min(v12, v9);
  let v14 = v13 + v11;
  let v15 = min(v14, v9);
  let v16 = v9 + 1u;
  let v17 = v16 + v8;
  let v18 = v17 * 256u;
  let v19 = v18 + v7;
  let v20 = v19 * 4u;
  let v21 = v20 >> 2u;
  let v22 = ST[(v21 * 4u) >> 2u];
  p1 = v22;
  p2 = v13;
  loop {
    let v23 = p2 + 8u;
    let v24 = (v23 <= v15);
    if !(v24) {
      break;
    }
    let v25 = p2 * 256u;
    let v26 = v25 + v7;
    let v27 = v26 * 4u;
    let v28 = v27 >> 2u;
    let v29 = ST[(v28 * 4u) >> 2u];
    let v30 = p2 + 1u;
    let v31 = v30 * 256u;
    let v32 = v31 + v7;
    let v33 = v32 * 4u;
    let v34 = v33 >> 2u;
    let v35 = ST[(v34 * 4u) >> 2u];
    let v36 = p2 + 2u;
    let v37 = v36 * 256u;
    let v38 = v37 + v7;
    let v39 = v38 * 4u;
    let v40 = v39 >> 2u;
    let v41 = ST[(v40 * 4u) >> 2u];
    let v42 = p2 + 3u;
    let v43 = v42 * 256u;
    let v44 = v43 + v7;
    let v45 = v44 * 4u;
    let v46 = v45 >> 2u;
    let v47 = ST[(v46 * 4u) >> 2u];
    let v48 = p2 + 4u;
    let v49 = v48 * 256u;
    let v50 = v49 + v7;
    let v51 = v50 * 4u;
    let v52 = v51 >> 2u;
    let v53 = ST[(v52 * 4u) >> 2u];
    let v54 = p2 + 5u;
    let v55 = v54 * 256u;
    let v56 = v55 + v7;
    let v57 = v56 * 4u;
    let v58 = v57 >> 2u;
    let v59 = ST[(v58 * 4u) >> 2u];
    let v60 = p2 + 6u;
    let v61 = v60 * 256u;
    let v62 = v61 + v7;
    let v63 = v62 * 4u;
    let v64 = v63 >> 2u;
    let v65 = ST[(v64 * 4u) >> 2u];
    let v66 = p2 + 7u;
    let v67 = v66 * 256u;
    let v68 = v67 + v7;
    let v69 = v68 * 4u;
    let v70 = v69 >> 2u;
    let v71 = ST[(v70 * 4u) >> 2u];
    ST[(v28 * 4u) >> 2u] = p1;
    let v72 = p1 + v29;
    ST[(v34 * 4u) >> 2u] = v72;
    let v73 = v72 + v35;
    ST[(v40 * 4u) >> 2u] = v73;
    let v74 = v73 + v41;
    ST[(v46 * 4u) >> 2u] = v74;
    let v75 = v74 + v47;
    ST[(v52 * 4u) >> 2u] = v75;
    let v76 = v75 + v53;
    ST[(v58 * 4u) >> 2u] = v76;
    let v77 = v76 + v59;
    ST[(v64 * 4u) >> 2u] = v77;
    let v78 = v77 + v65;
    ST[(v70 * 4u) >> 2u] = v78;
    let v79 = v78 + v71;
    continuing {
      p1 = v79;
      p2 = v23;
    }
  }
  p3 = p1;
  p4 = p2;
  loop {
    let v80 = (p4 < v15);
    if !(v80) {
      break;
    }
    let v81 = p4 * 256u;
    let v82 = v81 + v7;
    let v83 = v82 * 4u;
    let v84 = v83 >> 2u;
    let v85 = ST[(v84 * 4u) >> 2u];
    ST[(v84 * 4u) >> 2u] = p3;
    let v86 = p3 + v85;
    continuing {
      let v87 = p4 + 1u;
      p3 = v86;
      p4 = v87;
    }
  }
  return;
}
