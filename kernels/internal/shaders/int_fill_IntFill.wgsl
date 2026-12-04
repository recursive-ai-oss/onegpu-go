var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntFill(@builtin(workgroup_id) a_IntFill_gid: vec3<u32>, @builtin(local_invocation_id) a_IntFill_tid: vec3<u32>) {
  var p1: bool;
  var p2: bool;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: bool;
  var p8: u32;
  var p9: u32;
  var p10: u32;
  var v78: u32;
  let v10 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v10;
  let v11 = a_IntFill_gid;
  let v12 = a_IntFill_tid;
  loop {
    let v13 = ip[1][1];
    loop {
      let v14 = (v13 == 1u);
      if v14 {
        p1 = v14;
      } else {
        let v15 = (v13 == 2u);
        p1 = v15;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v16 = (v13 == 6u);
      if v16 {
        p2 = v16;
      } else {
        let v17 = (v13 == 7u);
        p2 = v17;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v18 = (v13 == 5u);
      if v18 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v19 = (p3 == 8u);
    if v19 {
      let v20 = ip[1][2];
      let v21 = v11[1];
      let v22 = v21 * v20;
      let v23 = v11[0];
      let v24 = v22 + v23;
      let v25 = v24 * 256u;
      let v26 = v12[0];
      let v27 = v25 + v26;
      let v28 = ip[0][0];
      let v29 = (v27 >= v28);
      if v29 {
        break;
      }
      let v30 = ip[0][3];
      let v31 = v30 + v27;
      let v32 = ip[2][0];
      let v33 = ip[2][1];
      let v34 = v31 * 8u;
      let v35 = v34 >> 2u;
      IO[(v35 * 4u) >> 2u] = v32;
      let v36 = v34 + 4u;
      let v37 = v36 >> 2u;
      IO[(v37 * 4u) >> 2u] = v33;
      break;
    }
    let v38 = 4u / p3;
    let v39 = ip[1][2];
    let v40 = v11[1];
    let v41 = v40 * v39;
    let v42 = v11[0];
    let v43 = v41 + v42;
    let v44 = v43 * 256u;
    let v45 = v12[0];
    let v46 = v44 + v45;
    let v47 = ip[0][3];
    let v48 = v47 / v38;
    let v49 = v46 + v48;
    let v50 = v49 * v38;
    let v51 = ip[0][0];
    let v52 = v47 + v51;
    let v53 = (v50 >= v52);
    if v53 {
      break;
    }
    let v54 = (v38 > 1u);
    if v54 {
      let v55 = v49 * 4u;
      let v56 = v55 >> 2u;
      let v57 = IO[(v56 * 4u) >> 2u];
      p4 = v57;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v58 = (p6 < v38);
      if !(v58) {
        break;
      }
      let v59 = v50 + p6;
      let v60 = i32(v59);
      let v61 = i32(v47);
      let v62 = v60 - v61;
      let v63 = (v62 < 0i);
      if v63 {
        p7 = v63;
      } else {
        let v64 = i32(v51);
        let v65 = (v62 >= v64);
        p7 = v65;
      }
      if p7 {
        p10 = p5;
        continue;
      }
      if v54 {
        let v66 = ip[2][0];
        let v67 = p3 * 8u;
        let v68 = p6 * v67;
        let v69 = (p3 == 2u);
        if v69 {
          p8 = 65535u;
        } else {
          p8 = 255u;
        }
        let v70 = v68 & 31u;
        let v71 = p8 << v70;
        let v72 = ~v71;
        let v73 = p5 & v72;
        let v74 = v66 << v70;
        let v75 = v74 & v71;
        let v76 = v73 | v75;
        p9 = v76;
      } else {
        let v77 = ip[2][0];
        p9 = v77;
      }
      p10 = p9;
      continuing {
        v78 = p6 + 1u;
        p5 = p10;
        p6 = v78;
      }
    }
    let v79 = v49 * 4u;
    let v80 = v79 >> 2u;
    IO[(v80 * 4u) >> 2u] = p5;
    break;
  }
  return;
}
