var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> kp: array<vec4<u32>, 5>;
@group(0) @binding(0) var<storage, read_write> KI: array<u32>;
@group(0) @binding(1) var<storage, read_write> KK: array<u32>;
@group(0) @binding(2) var<storage, read_write> KS: array<atomic<u32>>;

@compute @workgroup_size(256, 1, 1)
fn ScKeysNd(@builtin(workgroup_id) a_ScKeysNd_gid: vec3<u32>, @builtin(local_invocation_id) a_ScKeysNd_tid: vec3<u32>) {
  var p1: bool;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: u32;
  var p6: bool;
  var p7: u32;
  var p8: bool;
  var p9: i32;
  var p10: bool;
  var p11: u32;
  var p12: u32;
  var p13: bool;
  var p14: bool;
  var p15: u32;
  var p16: bool;
  var p17: u32;
  var p18: bool;
  let v18 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v18;
  let v19 = a_ScKeysNd_gid;
  let v20 = a_ScKeysNd_tid;
  loop {
    let v21 = kp[0][3];
    let v22 = v19[1];
    let v23 = v22 * v21;
    let v24 = v19[0];
    let v25 = v23 + v24;
    let v26 = v25 * 256u;
    let v27 = v20[0];
    let v28 = v26 + v27;
    let v29 = (v28 == 0u);
    if v29 {
      let v30 = kp[1][0];
      let v31 = (v30 != 0u);
      p1 = v31;
    } else {
      p1 = v29;
    }
    if p1 {
      let v32 = kp[1][0];
      atomicStore(&KS[1], v32);
    }
    let v33 = kp[0][0];
    let v34 = (v28 >= v33);
    if v34 {
      break;
    }
    let v35 = kp[1][2];
    let v36 = v28 / v35;
    let v37 = v28 % v35;
    let v38 = kp[1][3];
    p2 = 0u;
    p3 = true;
    p4 = 0u;
    loop {
      let v39 = (p4 < 6u);
      if !(v39) {
        break;
      }
      if p3 {
        let v40 = kp[1][1];
        let v41 = (p4 < v40);
        p6 = v41;
      } else {
        p6 = p3;
      }
      if p6 {
        let v42 = kp[0][1];
        let v43 = kp[0][2];
        let v44 = kp[1][1];
        let v45 = v36 * v44;
        let v46 = v43 + v45;
        let v47 = v46 + p4;
        loop {
          let v48 = (v42 == 8u);
          if v48 {
            let v49 = v47 * 8u;
            let v50 = v49 >> 2u;
            let v51 = KI[(v50 * 4u) >> 2u];
            let v52 = v49 + 4u;
            let v53 = v52 >> 2u;
            let v54 = KI[(v53 * 4u) >> 2u];
            let v55 = i32(v51);
            let v56 = v51 & 2147483648u;
            let v57 = (v56 != 0u);
            if v57 {
              p7 = 4294967295u;
            } else {
              p7 = 0u;
            }
            let v58 = (v54 == p7);
            p8 = v58;
            p9 = v55;
            break;
          }
          let v59 = v47 * 4u;
          let v60 = v59 >> 2u;
          let v61 = KI[(v60 * 4u) >> 2u];
          let v62 = i32(v61);
          p8 = true;
          p9 = v62;
          break;
        }
        let v63 = !p8;
        if v63 {
          p12 = u32();
          p13 = v63;
        } else {
          let v64 = kp[(p4 * 4u + 32u) >> 4u][((p4 * 4u + 32u) >> 2u) & 3u];
          loop {
            let v65 = i32(v64);
            let v66 = (p9 < 0i);
            if v66 {
              let v67 = -v65;
              let v68 = (p9 < v67);
              if v68 {
                p10 = false;
                p11 = 0u;
                break;
              }
              let v69 = p9 + v65;
              let v70 = u32(v69);
              p10 = true;
              p11 = v70;
              break;
            }
            let v71 = (p9 >= v65);
            if v71 {
              p10 = false;
              p11 = 0u;
              break;
            }
            let v72 = u32(p9);
            p10 = true;
            p11 = v72;
            break;
          }
          let v73 = !p10;
          p12 = p11;
          p13 = v73;
        }
        if p13 {
          let v74 = (v37 == 0u);
          if v74 {
            let v75 = kp[1][0];
            let v76 = (v75 != 0u);
            p14 = v76;
          } else {
            p14 = v74;
          }
          if p14 {
            let v77 = v45 + p4;
            let v78 = atomicMin(&KS[0], v77);
          }
          p15 = p2;
          p16 = false;
        } else {
          let v79 = kp[(p4 * 4u + 56u) >> 4u][((p4 * 4u + 56u) >> 2u) & 3u];
          let v80 = p12 * v79;
          let v81 = p2 + v80;
          p15 = v81;
          p16 = p3;
        }
        p17 = p15;
        p18 = p16;
      } else {
        p17 = p2;
        p18 = p3;
      }
      continuing {
        let v82 = p4 + 1u;
        p2 = p17;
        p3 = p18;
        p4 = v82;
      }
    }
    if p3 {
      let v83 = p2 + v37;
      p5 = v83;
    } else {
      p5 = v38;
    }
    let v84 = v28 * 4u;
    let v85 = v84 >> 2u;
    KK[(v85 * 4u) >> 2u] = p5;
    let v86 = v33 + v28;
    let v87 = v86 * 4u;
    let v88 = v87 >> 2u;
    KK[(v88 * 4u) >> 2u] = v28;
    break;
  }
  return;
}
