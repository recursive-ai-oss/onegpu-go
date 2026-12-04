var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> rq: array<vec4<u32>, 3>;
@group(0) @binding(0) var<storage, read_write> RS: array<u32>;
@group(0) @binding(1) var<storage, read_write> RM: array<u32>;
@group(0) @binding(2) var<storage, read_write> RY: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn I8Requant(@builtin(workgroup_id) a_I8Requant_gid: vec3<u32>, @builtin(local_invocation_id) a_I8Requant_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: f32;
  var p6: f32;
  var p7: bool;
  var p8: f32;
  var p9: u32;
  var v80: u32;
  let v9 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v9;
  let v10 = a_I8Requant_gid;
  let v11 = a_I8Requant_tid;
  loop {
    let v12 = rq[2][0];
    let v13 = v10[1];
    let v14 = v13 * v12;
    let v15 = v10[0];
    let v16 = v14 + v15;
    let v17 = v16 * 256u;
    let v18 = v11[0];
    let v19 = v17 + v18;
    let v20 = rq[0][2];
    let v21 = v20 / 4u;
    let v22 = v19 + v21;
    let v23 = v22 * 4u;
    let v24 = rq[0][1];
    let v25 = v20 + v24;
    let v26 = (v23 >= v25);
    if v26 {
      break;
    }
    let v27 = v23 >> 2u;
    let v28 = RY[(v27 * 4u) >> 2u];
    p1 = v28;
    p2 = 0u;
    loop {
      let v29 = (p2 < 4u);
      if !(v29) {
        break;
      }
      let v30 = v23 + p2;
      let v31 = i32(v30);
      let v32 = i32(v20);
      let v33 = v31 - v32;
      let v34 = (v33 < 0i);
      if v34 {
        p3 = v34;
      } else {
        let v35 = i32(v24);
        let v36 = (v33 >= v35);
        p3 = v36;
      }
      if p3 {
        p9 = p1;
        continue;
      }
      let v37 = u32(v33);
      let v38 = rq[0][0];
      let v39 = v37 % v38;
      let v40 = rq[0][3];
      let v41 = v40 + v37;
      let v42 = v41 * 4u;
      let v43 = v42 >> 2u;
      let v44 = RS[(v43 * 4u) >> 2u];
      let v45 = i32(v44);
      let v46 = f32(v45);
      let v47 = rq[1][1];
      let v48 = rq[1][0];
      let v49 = (v48 != 0u);
      if v49 {
        p4 = v39;
      } else {
        p4 = 0u;
      }
      let v50 = v47 + p4;
      let v51 = v50 * 4u;
      let v52 = v51 >> 2u;
      let v53 = RM[(v52 * 4u) >> 2u];
      let v54 = bitcast<f32>(v53);
      let v55 = v46 * v54;
      let v56 = round(v55);
      let v57 = rq[1][3];
      let v58 = (v57 != 0u);
      if v58 {
        p5 = -128.0f;
      } else {
        p5 = 0.0f;
      }
      if v58 {
        p6 = 127.0f;
      } else {
        p6 = 255.0f;
      }
      let v59 = bitcast<u32>(v56);
      let v60 = v59 & 2139095040u;
      let v61 = (v60 == 2139095040u);
      if v61 {
        let v62 = v59 & 8388607u;
        let v63 = (v62 != 0u);
        p7 = v63;
      } else {
        p7 = v61;
      }
      if p7 {
        p8 = p5;
      } else {
        let v64 = rq[1][2];
        let v65 = i32(v64);
        let v66 = f32(v65);
        let v67 = v56 + v66;
        let v68 = clamp(v67, p5, p6);
        p8 = v68;
      }
      let v69 = i32(p8);
      let v70 = u32(v69);
      let v71 = v70 & 255u;
      let v72 = p2 * 8u;
      let v73 = v72 & 31u;
      let v74 = 255u << v73;
      let v75 = ~v74;
      let v76 = p1 & v75;
      let v77 = v71 << v73;
      let v78 = v77 & v74;
      let v79 = v76 | v78;
      p9 = v79;
      continuing {
        v80 = p2 + 1u;
        p1 = p9;
        p2 = v80;
      }
    }
    RY[(v27 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
