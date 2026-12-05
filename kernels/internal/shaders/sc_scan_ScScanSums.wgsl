var<private> kErfInv: array<f32, 80>;
@group(0) @binding(1) var<uniform> sp: array<vec4<u32>, 1>;
@group(0) @binding(0) var<storage, read_write> ST: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn ScScanSums(@builtin(workgroup_id) a_ScScanSums_gid: vec3<u32>, @builtin(local_invocation_id) a_ScScanSums_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: u32;
  var p4: u32;
  let v4 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v4;
  let v5 = a_ScScanSums_gid;
  let v6 = a_ScScanSums_tid;
  let v7 = v6[0];
  let v8 = v5[0];
  let v9 = sp[0][0];
  let v10 = v9 + 15u;
  let v11 = v10 / 16u;
  let v12 = v8 * v11;
  let v13 = min(v12, v9);
  let v14 = v13 + v11;
  let v15 = min(v14, v9);
  p1 = 0u;
  p2 = v13;
  loop {
    let v16 = p2 + 8u;
    let v17 = (v16 <= v15);
    if !(v17) {
      break;
    }
    let v18 = p2 * 256u;
    let v19 = v18 + v7;
    let v20 = v19 * 4u;
    let v21 = v20 >> 2u;
    let v22 = ST[(v21 * 4u) >> 2u];
    let v23 = p2 + 1u;
    let v24 = v23 * 256u;
    let v25 = v24 + v7;
    let v26 = v25 * 4u;
    let v27 = v26 >> 2u;
    let v28 = ST[(v27 * 4u) >> 2u];
    let v29 = p2 + 2u;
    let v30 = v29 * 256u;
    let v31 = v30 + v7;
    let v32 = v31 * 4u;
    let v33 = v32 >> 2u;
    let v34 = ST[(v33 * 4u) >> 2u];
    let v35 = p2 + 3u;
    let v36 = v35 * 256u;
    let v37 = v36 + v7;
    let v38 = v37 * 4u;
    let v39 = v38 >> 2u;
    let v40 = ST[(v39 * 4u) >> 2u];
    let v41 = p2 + 4u;
    let v42 = v41 * 256u;
    let v43 = v42 + v7;
    let v44 = v43 * 4u;
    let v45 = v44 >> 2u;
    let v46 = ST[(v45 * 4u) >> 2u];
    let v47 = p2 + 5u;
    let v48 = v47 * 256u;
    let v49 = v48 + v7;
    let v50 = v49 * 4u;
    let v51 = v50 >> 2u;
    let v52 = ST[(v51 * 4u) >> 2u];
    let v53 = p2 + 6u;
    let v54 = v53 * 256u;
    let v55 = v54 + v7;
    let v56 = v55 * 4u;
    let v57 = v56 >> 2u;
    let v58 = ST[(v57 * 4u) >> 2u];
    let v59 = p2 + 7u;
    let v60 = v59 * 256u;
    let v61 = v60 + v7;
    let v62 = v61 * 4u;
    let v63 = v62 >> 2u;
    let v64 = ST[(v63 * 4u) >> 2u];
    let v65 = v22 + v28;
    let v66 = v65 + v34;
    let v67 = v66 + v40;
    let v68 = v67 + v46;
    let v69 = v68 + v52;
    let v70 = v69 + v58;
    let v71 = v70 + v64;
    let v72 = p1 + v71;
    continuing {
      p1 = v72;
      p2 = v16;
    }
  }
  p3 = p1;
  p4 = p2;
  loop {
    let v73 = (p4 < v15);
    if !(v73) {
      break;
    }
    let v74 = p4 * 256u;
    let v75 = v74 + v7;
    let v76 = v75 * 4u;
    let v77 = v76 >> 2u;
    let v78 = ST[(v77 * 4u) >> 2u];
    let v79 = p3 + v78;
    continuing {
      let v80 = p4 + 1u;
      p3 = v79;
      p4 = v80;
    }
  }
  let v81 = v9 + 1u;
  let v82 = v81 + v8;
  let v83 = v82 * 256u;
  let v84 = v83 + v7;
  let v85 = v84 * 4u;
  let v86 = v85 >> 2u;
  ST[(v86 * 4u) >> 2u] = p3;
  return;
}
