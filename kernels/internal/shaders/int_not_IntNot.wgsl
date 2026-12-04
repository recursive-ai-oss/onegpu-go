var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> IA: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntNot(@builtin(workgroup_id) a_IntNot_gid: vec3<u32>, @builtin(local_invocation_id) a_IntNot_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: u32;
  var v44: u32;
  var v54: u32;
  let v5 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v5;
  let v6 = a_IntNot_gid;
  let v7 = a_IntNot_tid;
  loop {
    let v8 = ip[1][2];
    let v9 = v6[1];
    let v10 = v9 * v8;
    let v11 = v6[0];
    let v12 = v10 + v11;
    let v13 = v12 * 256u;
    let v14 = v7[0];
    let v15 = v13 + v14;
    let v16 = ip[0][3];
    let v17 = v16 / 4u;
    let v18 = v15 + v17;
    let v19 = v18 * 4u;
    let v20 = ip[0][0];
    let v21 = v16 + v20;
    let v22 = (v19 >= v21);
    if v22 {
      break;
    }
    let v23 = v19 >> 2u;
    let v24 = IO[(v23 * 4u) >> 2u];
    p1 = v24;
    p2 = 0u;
    loop {
      let v25 = (p2 < 4u);
      if !(v25) {
        break;
      }
      let v26 = v19 + p2;
      let v27 = i32(v26);
      let v28 = i32(v16);
      let v29 = v27 - v28;
      let v30 = (v29 < 0i);
      if v30 {
        p3 = v30;
      } else {
        let v31 = i32(v20);
        let v32 = (v29 >= v31);
        p3 = v32;
      }
      if p3 {
        p5 = p1;
        continue;
      }
      let v33 = ip[0][1];
      let v34 = u32(v29);
      let v35 = v33 + v34;
      loop {
        let v36 = v35 >> 2u;
        let v37 = v36 * 4u;
        let v38 = v37 >> 2u;
        let v39 = IA[(v38 * 4u) >> 2u];
        let v40 = v35 & 3u;
        let v41 = v40 * 8u;
        let v42 = v41 & 31u;
        let v43 = v39 >> v42;
        v44 = v43 & 255u;
        break;
      }
      let v45 = (v44 == 0u);
      if v45 {
        p4 = 1u;
      } else {
        p4 = 0u;
      }
      let v46 = p2 * 8u;
      let v47 = v46 & 31u;
      let v48 = 255u << v47;
      let v49 = ~v48;
      let v50 = p1 & v49;
      let v51 = p4 << v47;
      let v52 = v51 & v48;
      let v53 = v50 | v52;
      p5 = v53;
      continuing {
        v54 = p2 + 1u;
        p1 = p5;
        p2 = v54;
      }
    }
    IO[(v23 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
