var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> IA: array<u32>;
@group(0) @binding(1) var<storage, read_write> IB: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntLogic(@builtin(workgroup_id) a_IntLogic_gid: vec3<u32>, @builtin(local_invocation_id) a_IntLogic_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: i32;
  var p6: u32;
  var p7: u32;
  var p8: bool;
  var p9: bool;
  var p10: bool;
  var p11: bool;
  var p12: u32;
  var p13: u32;
  var v63: u32;
  var v73: u32;
  var v87: u32;
  let v13 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v13;
  let v14 = a_IntLogic_gid;
  let v15 = a_IntLogic_tid;
  loop {
    let v16 = ip[1][2];
    let v17 = v14[1];
    let v18 = v17 * v16;
    let v19 = v14[0];
    let v20 = v18 + v19;
    let v21 = v20 * 256u;
    let v22 = v15[0];
    let v23 = v21 + v22;
    let v24 = ip[0][3];
    let v25 = v24 / 4u;
    let v26 = v23 + v25;
    let v27 = v26 * 4u;
    let v28 = ip[0][0];
    let v29 = v24 + v28;
    let v30 = (v27 >= v29);
    if v30 {
      break;
    }
    let v31 = v27 >> 2u;
    let v32 = IO[(v31 * 4u) >> 2u];
    p1 = v32;
    p2 = 0u;
    loop {
      let v33 = (p2 < 4u);
      if !(v33) {
        break;
      }
      let v34 = v27 + p2;
      let v35 = i32(v34);
      let v36 = i32(v24);
      let v37 = v35 - v36;
      let v38 = (v37 < 0i);
      if v38 {
        p3 = v38;
      } else {
        let v39 = i32(v28);
        let v40 = (v37 >= v39);
        p3 = v40;
      }
      if p3 {
        p13 = p1;
        continue;
      }
      let v41 = u32(v37);
      let v42 = ip[0][1];
      let v43 = ip[0][2];
      p4 = v41;
      p5 = 5i;
      p6 = v42;
      p7 = v43;
      loop {
        let v44 = (p5 >= 0i);
        if !(v44) {
          break;
        }
        let v45 = ip[((u32(p5)) * 4u + 48u) >> 4u][(((u32(p5)) * 4u + 48u) >> 2u) & 3u];
        let v46 = p4 % v45;
        let v47 = p4 / v45;
        let v48 = ip[((u32(p5)) * 4u + 72u) >> 4u][(((u32(p5)) * 4u + 72u) >> 2u) & 3u];
        let v49 = v46 * v48;
        let v50 = p6 + v49;
        let v51 = ip[((u32(p5)) * 4u + 96u) >> 4u][(((u32(p5)) * 4u + 96u) >> 2u) & 3u];
        let v52 = v46 * v51;
        let v53 = p7 + v52;
        continuing {
          let v54 = p5 - 1i;
          p4 = v47;
          p5 = v54;
          p6 = v50;
          p7 = v53;
        }
      }
      loop {
        let v55 = p6 >> 2u;
        let v56 = v55 * 4u;
        let v57 = v56 >> 2u;
        let v58 = IA[(v57 * 4u) >> 2u];
        let v59 = p6 & 3u;
        let v60 = v59 * 8u;
        let v61 = v60 & 31u;
        let v62 = v58 >> v61;
        v63 = v62 & 255u;
        break;
      }
      let v64 = (v63 != 0u);
      loop {
        let v65 = p7 >> 2u;
        let v66 = v65 * 4u;
        let v67 = v66 >> 2u;
        let v68 = IB[(v67 * 4u) >> 2u];
        let v69 = p7 & 3u;
        let v70 = v69 * 8u;
        let v71 = v70 & 31u;
        let v72 = v68 >> v71;
        v73 = v72 & 255u;
        break;
      }
      let v74 = (v73 != 0u);
      let v75 = ip[1][0];
      let v76 = (v75 == 0u);
      if v76 {
        if v64 {
          p10 = v74;
        } else {
          p10 = v64;
        }
        p11 = p10;
      } else {
        let v77 = (v75 == 1u);
        if v77 {
          if v64 {
            p8 = v64;
          } else {
            p8 = v74;
          }
          p9 = p8;
        } else {
          let v78 = (v64 != v74);
          p9 = v78;
        }
        p11 = p9;
      }
      if p11 {
        p12 = 1u;
      } else {
        p12 = 0u;
      }
      let v79 = p2 * 8u;
      let v80 = v79 & 31u;
      let v81 = 255u << v80;
      let v82 = ~v81;
      let v83 = p1 & v82;
      let v84 = p12 << v80;
      let v85 = v84 & v81;
      let v86 = v83 | v85;
      p13 = v86;
      continuing {
        v87 = p2 + 1u;
        p1 = p13;
        p2 = v87;
      }
    }
    IO[(v31 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
