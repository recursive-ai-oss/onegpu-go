var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> IA: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntUnary(@builtin(workgroup_id) a_IntUnary_gid: vec3<u32>, @builtin(local_invocation_id) a_IntUnary_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: u32;
  var p8: u32;
  let v8 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v8;
  let v9 = a_IntUnary_gid;
  let v10 = a_IntUnary_tid;
  loop {
    let v11 = ip[1][2];
    let v12 = v9[1];
    let v13 = v12 * v11;
    let v14 = v9[0];
    let v15 = v13 + v14;
    let v16 = v15 * 256u;
    let v17 = v10[0];
    let v18 = v16 + v17;
    let v19 = ip[0][0];
    let v20 = (v18 >= v19);
    if v20 {
      break;
    }
    let v21 = ip[1][1];
    let v22 = (v21 == 5u);
    if v22 {
      let v23 = ip[0][1];
      let v24 = v23 + v18;
      let v25 = v24 * 8u;
      let v26 = v25 >> 2u;
      let v27 = IA[(v26 * 4u) >> 2u];
      let v28 = v25 + 4u;
      let v29 = v28 >> 2u;
      let v30 = IA[(v29 * 4u) >> 2u];
      let v31 = ip[0][3];
      let v32 = v31 + v18;
      let v33 = ip[1][0];
      let v34 = (v33 == 0u);
      if v34 {
        let v35 = ~v27;
        let v36 = v35 + 1u;
        let v37 = ~v30;
        let v38 = (v36 == 0u);
        if v38 {
          p6 = 1u;
        } else {
          p6 = 0u;
        }
        let v39 = v37 + p6;
        p7 = v36;
        p8 = v39;
      } else {
        let v40 = v30 & 2147483648u;
        let v41 = (v40 != 0u);
        if v41 {
          let v42 = ~v27;
          let v43 = v42 + 1u;
          let v44 = ~v30;
          let v45 = (v43 == 0u);
          if v45 {
            p3 = 1u;
          } else {
            p3 = 0u;
          }
          let v46 = v44 + p3;
          p4 = v43;
          p5 = v46;
        } else {
          p4 = v27;
          p5 = v30;
        }
        p7 = p4;
        p8 = p5;
      }
      let v47 = v32 * 8u;
      let v48 = v47 >> 2u;
      IO[(v48 * 4u) >> 2u] = p7;
      let v49 = v47 + 4u;
      let v50 = v49 >> 2u;
      IO[(v50 * 4u) >> 2u] = p8;
    } else {
      let v51 = ip[0][1];
      let v52 = v51 + v18;
      let v53 = v52 * 4u;
      let v54 = v53 >> 2u;
      let v55 = IA[(v54 * 4u) >> 2u];
      let v56 = ip[1][0];
      let v57 = (v56 == 0u);
      if v57 {
        let v58 = 0u - v55;
        p2 = v58;
      } else {
        let v59 = i32(v55);
        let v60 = (v59 < 0i);
        if v60 {
          let v61 = 0u - v55;
          p1 = v61;
        } else {
          p1 = v55;
        }
        p2 = p1;
      }
      let v62 = ip[0][3];
      let v63 = v62 + v18;
      let v64 = v63 * 4u;
      let v65 = v64 >> 2u;
      IO[(v65 * 4u) >> 2u] = p2;
    }
    break;
  }
  return;
}
