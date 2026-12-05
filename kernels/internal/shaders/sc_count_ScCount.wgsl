var<private> kErfInv: array<f32, 80>;
@group(0) @binding(2) var<uniform> sp: array<vec4<u32>, 2>;
@group(0) @binding(0) var<storage, read_write> CK: array<u32>;
@group(0) @binding(1) var<storage, read_write> CT: array<u32>;
var<workgroup> hc: array<atomic<u32>, 256>;

@compute @workgroup_size(256, 1, 1)
fn ScCount(@builtin(workgroup_id) a_ScCount_gid: vec3<u32>, @builtin(local_invocation_id) a_ScCount_tid: vec3<u32>) {
  let v0 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v0;
  let v1 = a_ScCount_gid;
  let v2 = a_ScCount_tid;
  let v3 = sp[0][3];
  let v4 = v1[1];
  let v5 = v4 * v3;
  let v6 = v1[0];
  let v7 = v5 + v6;
  let v8 = v7 * 256u;
  let v9 = v2[0];
  let v10 = v8 + v9;
  atomicStore(&hc[v9], 0u);
  workgroupBarrier();
  let v11 = sp[0][0];
  let v12 = (v10 < v11);
  if v12 {
    let v13 = v10 * 4u;
    let v14 = v13 >> 2u;
    let v15 = CK[(v14 * 4u) >> 2u];
    let v16 = sp[0][1];
    let v17 = v16 & 31u;
    let v18 = v15 >> v17;
    let v19 = sp[1][0];
    let v20 = v18 & v19;
    let v21 = atomicAdd(&hc[v20], 1u);
  }
  workgroupBarrier();
  let v22 = v10 >> 8u;
  let v23 = sp[0][2];
  let v24 = (v22 < v23);
  if v24 {
    let v25 = v22 * 256u;
    let v26 = v25 + v9;
    let v27 = v26 * 4u;
    let v28 = v27 >> 2u;
    let v29 = atomicLoad(&hc[v9]);
    CT[(v28 * 4u) >> 2u] = v29;
  }
  return;
}
