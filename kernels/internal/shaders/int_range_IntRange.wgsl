var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntRange(@builtin(workgroup_id) a_IntRange_gid: vec3<u32>, @builtin(local_invocation_id) a_IntRange_tid: vec3<u32>) {
  var p1: u32;
  let v1 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v1;
  let v2 = a_IntRange_gid;
  let v3 = a_IntRange_tid;
  loop {
    let v4 = ip[1][2];
    let v5 = v2[1];
    let v6 = v5 * v4;
    let v7 = v2[0];
    let v8 = v6 + v7;
    let v9 = v8 * 256u;
    let v10 = v3[0];
    let v11 = v9 + v10;
    let v12 = ip[0][0];
    let v13 = (v11 >= v12);
    if v13 {
      break;
    }
    let v14 = ip[1][1];
    let v15 = (v14 == 0u);
    if v15 {
      let v16 = f32(v11);
      let v17 = ip[2][2];
      let v18 = bitcast<f32>(v17);
      let v19 = v16 * v18;
      let v20 = ip[2][0];
      let v21 = bitcast<f32>(v20);
      let v22 = v19 + v21;
      let v23 = ip[0][3];
      let v24 = v23 + v11;
      let v25 = v24 * 4u;
      let v26 = v25 >> 2u;
      let v27 = bitcast<u32>(v22);
      IO[(v26 * 4u) >> 2u] = v27;
    } else {
      let v28 = (v14 == 5u);
      if v28 {
        let v29 = ip[2][0];
        let v30 = ip[2][1];
        let v31 = ip[2][2];
        let v32 = ip[2][3];
        let v33 = v31 & 65535u;
        let v34 = v31 >> 16u;
        let v35 = v11 & 65535u;
        let v36 = v11 >> 16u;
        let v37 = v33 * v35;
        let v38 = v33 * v36;
        let v39 = v34 * v35;
        let v40 = v34 * v36;
        let v41 = v37 >> 16u;
        let v42 = v38 & 65535u;
        let v43 = v41 + v42;
        let v44 = v39 & 65535u;
        let v45 = v43 + v44;
        let v46 = v37 & 65535u;
        let v47 = v45 << 16u;
        let v48 = v46 | v47;
        let v49 = v38 >> 16u;
        let v50 = v40 + v49;
        let v51 = v39 >> 16u;
        let v52 = v50 + v51;
        let v53 = v45 >> 16u;
        let v54 = v52 + v53;
        let v55 = v32 * v11;
        let v56 = v54 + v55;
        let v57 = v29 + v48;
        let v58 = v30 + v56;
        let v59 = (v57 < v29);
        if v59 {
          p1 = 1u;
        } else {
          p1 = 0u;
        }
        let v60 = v58 + p1;
        let v61 = ip[0][3];
        let v62 = v61 + v11;
        let v63 = v62 * 8u;
        let v64 = v63 >> 2u;
        IO[(v64 * 4u) >> 2u] = v57;
        let v65 = v63 + 4u;
        let v66 = v65 >> 2u;
        IO[(v66 * 4u) >> 2u] = v60;
      } else {
        let v67 = ip[0][3];
        let v68 = v67 + v11;
        let v69 = v68 * 4u;
        let v70 = v69 >> 2u;
        let v71 = ip[2][0];
        let v72 = ip[2][2];
        let v73 = v72 * v11;
        let v74 = v71 + v73;
        IO[(v70 * 4u) >> 2u] = v74;
      }
    }
    break;
  }
  return;
}
