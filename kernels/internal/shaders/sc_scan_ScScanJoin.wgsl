var<private> kErfInv: array<f32, 80>;
@group(0) @binding(1) var<uniform> sp: array<vec4<u32>, 1>;
@group(0) @binding(0) var<storage, read_write> ST: array<u32>;
var<workgroup> tot: array<u32, 256>;

@compute @workgroup_size(256, 1, 1)
fn ScScanJoin(@builtin(local_invocation_id) a_ScScanJoin_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: u32;
  var p4: u32;
  let v4 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v4;
  let v5 = a_ScScanJoin_tid;
  let v6 = v5[0];
  p1 = 0u;
  p2 = 0u;
  loop {
    let v7 = (p2 < 16u);
    if !(v7) {
      break;
    }
    let v8 = sp[0][0];
    let v9 = v8 + 1u;
    let v10 = v9 + p2;
    let v11 = v10 * 256u;
    let v12 = v11 + v6;
    let v13 = v12 * 4u;
    let v14 = v13 >> 2u;
    let v15 = ST[(v14 * 4u) >> 2u];
    ST[(v14 * 4u) >> 2u] = p1;
    let v16 = p1 + v15;
    continuing {
      let v17 = p2 + 1u;
      p1 = v16;
      p2 = v17;
    }
  }
  tot[v6] = p1;
  workgroupBarrier();
  let v18 = (v6 == 0u);
  if v18 {
    p3 = 0u;
    p4 = 0u;
    loop {
      let v19 = (p4 < 256u);
      if !(v19) {
        break;
      }
      let v20 = tot[p4];
      tot[p4] = p3;
      let v21 = p3 + v20;
      continuing {
        let v22 = p4 + 1u;
        p3 = v21;
        p4 = v22;
      }
    }
  }
  workgroupBarrier();
  let v23 = sp[0][0];
  let v24 = v23 * 256u;
  let v25 = v24 + v6;
  let v26 = v25 * 4u;
  let v27 = v26 >> 2u;
  let v28 = tot[v6];
  ST[(v27 * 4u) >> 2u] = v28;
  return;
}
