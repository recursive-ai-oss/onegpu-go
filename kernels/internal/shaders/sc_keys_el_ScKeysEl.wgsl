var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> kp: array<vec4<u32>, 6>;
@group(0) @binding(0) var<storage, read_write> KI: array<u32>;
@group(0) @binding(1) var<storage, read_write> KK: array<u32>;
@group(0) @binding(2) var<storage, read_write> KS: array<atomic<u32>>;

@compute @workgroup_size(256, 1, 1)
fn ScKeysEl(@builtin(workgroup_id) a_ScKeysEl_gid: vec3<u32>, @builtin(local_invocation_id) a_ScKeysEl_tid: vec3<u32>) {
  var p1: bool;
  var p2: u32;
  var p3: u32;
  var p4: i32;
  var p5: u32;
  var p6: bool;
  var p7: i32;
  var p8: bool;
  var p9: u32;
  var p10: u32;
  var p11: bool;
  var p12: u32;
  var p13: u32;
  var p14: u32;
  var p15: u32;
  let v15 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v15;
  let v16 = a_ScKeysEl_gid;
  let v17 = a_ScKeysEl_tid;
  loop {
    let v18 = kp[0][3];
    let v19 = v16[1];
    let v20 = v19 * v18;
    let v21 = v16[0];
    let v22 = v20 + v21;
    let v23 = v22 * 256u;
    let v24 = v17[0];
    let v25 = v23 + v24;
    let v26 = (v25 == 0u);
    if v26 {
      let v27 = kp[1][0];
      let v28 = (v27 != 0u);
      p1 = v28;
    } else {
      p1 = v26;
    }
    if p1 {
      let v29 = kp[1][0];
      atomicStore(&KS[1], v29);
    }
    let v30 = kp[0][0];
    let v31 = (v25 >= v30);
    if v31 {
      break;
    }
    p2 = v25;
    p3 = 0u;
    p4 = 5i;
    loop {
      let v32 = (p4 >= 0i);
      if !(v32) {
        break;
      }
      let v33 = u32(p4);
      let v34 = kp[1][1];
      let v35 = (v33 < v34);
      if v35 {
        let v36 = kp[((u32(p4)) * 4u + 48u) >> 4u][(((u32(p4)) * 4u + 48u) >> 2u) & 3u];
        let v37 = p2 % v36;
        let v38 = p2 / v36;
        let v39 = kp[1][2];
        let v40 = (v33 != v39);
        if v40 {
          let v41 = kp[((u32(p4)) * 4u + 72u) >> 4u][(((u32(p4)) * 4u + 72u) >> 2u) & 3u];
          let v42 = v37 * v41;
          let v43 = p3 + v42;
          p13 = v43;
        } else {
          p13 = p3;
        }
        p14 = v38;
        p15 = p13;
      } else {
        p14 = p2;
        p15 = p3;
      }
      continuing {
        let v44 = p4 - 1i;
        p2 = p14;
        p3 = p15;
        p4 = v44;
      }
    }
    let v45 = kp[2][0];
    let v46 = kp[0][1];
    let v47 = kp[0][2];
    let v48 = v47 + v25;
    loop {
      let v49 = (v46 == 8u);
      if v49 {
        let v50 = v48 * 8u;
        let v51 = v50 >> 2u;
        let v52 = KI[(v51 * 4u) >> 2u];
        let v53 = v50 + 4u;
        let v54 = v53 >> 2u;
        let v55 = KI[(v54 * 4u) >> 2u];
        let v56 = i32(v52);
        let v57 = v52 & 2147483648u;
        let v58 = (v57 != 0u);
        if v58 {
          p5 = 4294967295u;
        } else {
          p5 = 0u;
        }
        let v59 = (v55 == p5);
        p6 = v59;
        p7 = v56;
        break;
      }
      let v60 = v48 * 4u;
      let v61 = v60 >> 2u;
      let v62 = KI[(v61 * 4u) >> 2u];
      let v63 = i32(v62);
      p6 = true;
      p7 = v63;
      break;
    }
    if p6 {
      let v64 = kp[1][3];
      loop {
        let v65 = i32(v64);
        let v66 = (p7 < 0i);
        if v66 {
          let v67 = -v65;
          let v68 = (p7 < v67);
          if v68 {
            p8 = false;
            p9 = 0u;
            break;
          }
          let v69 = p7 + v65;
          let v70 = u32(v69);
          p8 = true;
          p9 = v70;
          break;
        }
        let v71 = (p7 >= v65);
        if v71 {
          p8 = false;
          p9 = 0u;
          break;
        }
        let v72 = u32(p7);
        p8 = true;
        p9 = v72;
        break;
      }
      p10 = p9;
      p11 = p8;
    } else {
      p10 = u32();
      p11 = p6;
    }
    if p11 {
      let v73 = kp[1][2];
      let v74 = kp[(v73 * 4u + 72u) >> 4u][((v73 * 4u + 72u) >> 2u) & 3u];
      let v75 = p10 * v74;
      let v76 = p3 + v75;
      p12 = v76;
    } else {
      let v77 = kp[1][0];
      let v78 = (v77 != 0u);
      if v78 {
        let v79 = atomicMin(&KS[0], v25);
      }
      p12 = v45;
    }
    let v80 = v25 * 4u;
    let v81 = v80 >> 2u;
    KK[(v81 * 4u) >> 2u] = p12;
    let v82 = v30 + v25;
    let v83 = v82 * 4u;
    let v84 = v83 >> 2u;
    KK[(v84 * 4u) >> 2u] = v25;
    break;
  }
  return;
}
