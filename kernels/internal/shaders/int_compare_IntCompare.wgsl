var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> IA: array<u32>;
@group(0) @binding(1) var<storage, read_write> IB: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntCompare(@builtin(workgroup_id) a_IntCompare_gid: vec3<u32>, @builtin(local_invocation_id) a_IntCompare_tid: vec3<u32>) {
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
  var p12: bool;
  var p13: bool;
  var p14: bool;
  var p15: bool;
  var p16: bool;
  var p17: bool;
  var p18: bool;
  var p19: u32;
  var p20: u32;
  var v95: u32;
  var v104: u32;
  var v129: u32;
  let v20 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v20;
  let v21 = a_IntCompare_gid;
  let v22 = a_IntCompare_tid;
  loop {
    let v23 = ip[1][2];
    let v24 = v21[1];
    let v25 = v24 * v23;
    let v26 = v21[0];
    let v27 = v25 + v26;
    let v28 = v27 * 256u;
    let v29 = v22[0];
    let v30 = v28 + v29;
    let v31 = ip[0][3];
    let v32 = v31 / 4u;
    let v33 = v30 + v32;
    let v34 = v33 * 4u;
    let v35 = ip[0][0];
    let v36 = v31 + v35;
    let v37 = (v34 >= v36);
    if v37 {
      break;
    }
    let v38 = v34 >> 2u;
    let v39 = IO[(v38 * 4u) >> 2u];
    p1 = v39;
    p2 = 0u;
    loop {
      let v40 = (p2 < 4u);
      if !(v40) {
        break;
      }
      let v41 = v34 + p2;
      let v42 = i32(v41);
      let v43 = i32(v31);
      let v44 = v42 - v43;
      let v45 = (v44 < 0i);
      if v45 {
        p3 = v45;
      } else {
        let v46 = i32(v35);
        let v47 = (v44 >= v46);
        p3 = v47;
      }
      if p3 {
        p20 = p1;
        continue;
      }
      let v48 = u32(v44);
      let v49 = ip[0][1];
      let v50 = ip[0][2];
      p4 = v48;
      p5 = 5i;
      p6 = v49;
      p7 = v50;
      loop {
        let v51 = (p5 >= 0i);
        if !(v51) {
          break;
        }
        let v52 = ip[((u32(p5)) * 4u + 48u) >> 4u][(((u32(p5)) * 4u + 48u) >> 2u) & 3u];
        let v53 = p4 % v52;
        let v54 = p4 / v52;
        let v55 = ip[((u32(p5)) * 4u + 72u) >> 4u][(((u32(p5)) * 4u + 72u) >> 2u) & 3u];
        let v56 = v53 * v55;
        let v57 = p6 + v56;
        let v58 = ip[((u32(p5)) * 4u + 96u) >> 4u][(((u32(p5)) * 4u + 96u) >> 2u) & 3u];
        let v59 = v53 * v58;
        let v60 = p7 + v59;
        continuing {
          let v61 = p5 - 1i;
          p4 = v54;
          p5 = v61;
          p6 = v57;
          p7 = v60;
        }
      }
      let v62 = ip[1][1];
      let v63 = (v62 == 5u);
      if v63 {
        let v64 = p6 * 8u;
        let v65 = v64 >> 2u;
        let v66 = IA[(v65 * 4u) >> 2u];
        let v67 = v64 + 4u;
        let v68 = v67 >> 2u;
        let v69 = IA[(v68 * 4u) >> 2u];
        let v70 = p7 * 8u;
        let v71 = v70 >> 2u;
        let v72 = IB[(v71 * 4u) >> 2u];
        let v73 = v70 + 4u;
        let v74 = v73 >> 2u;
        let v75 = IB[(v74 * 4u) >> 2u];
        loop {
          let v76 = v69 & 2147483648u;
          let v77 = (v76 != 0u);
          let v78 = v75 & 2147483648u;
          let v79 = (v78 != 0u);
          let v80 = (v77 != v79);
          if v80 {
            p12 = v77;
            break;
          }
          let v81 = (v69 < v75);
          if v81 {
            p11 = v81;
          } else {
            let v82 = (v69 == v75);
            if v82 {
              let v83 = (v66 < v72);
              p10 = v83;
            } else {
              p10 = v82;
            }
            p11 = p10;
          }
          p12 = p11;
          break;
        }
        let v84 = (v66 == v72);
        if v84 {
          let v85 = (v69 == v75);
          p13 = v85;
        } else {
          p13 = v84;
        }
        p14 = p12;
        p15 = p13;
      } else {
        let v86 = (v62 == 6u);
        if v86 {
          loop {
            let v87 = p6 >> 2u;
            let v88 = v87 * 4u;
            let v89 = v88 >> 2u;
            let v90 = IA[(v89 * 4u) >> 2u];
            let v91 = p6 & 3u;
            let v92 = v91 * 8u;
            let v93 = v92 & 31u;
            let v94 = v90 >> v93;
            v95 = v94 & 255u;
            break;
          }
          loop {
            let v96 = p7 >> 2u;
            let v97 = v96 * 4u;
            let v98 = v97 >> 2u;
            let v99 = IB[(v98 * 4u) >> 2u];
            let v100 = p7 & 3u;
            let v101 = v100 * 8u;
            let v102 = v101 & 31u;
            let v103 = v99 >> v102;
            v104 = v103 & 255u;
            break;
          }
          let v105 = (v95 < v104);
          let v106 = (v95 == v104);
          p8 = v105;
          p9 = v106;
        } else {
          let v107 = p6 * 4u;
          let v108 = v107 >> 2u;
          let v109 = IA[(v108 * 4u) >> 2u];
          let v110 = i32(v109);
          let v111 = p7 * 4u;
          let v112 = v111 >> 2u;
          let v113 = IB[(v112 * 4u) >> 2u];
          let v114 = i32(v113);
          let v115 = (v110 < v114);
          let v116 = (v110 == v114);
          p8 = v115;
          p9 = v116;
        }
        p14 = p8;
        p15 = p9;
      }
      let v117 = ip[1][0];
      switch v117 {
        case 0u: {
          p18 = p15;
        }
        case 1u: {
          p18 = p14;
        }
        case 2u: {
          let v118 = !p14;
          if v118 {
            let v119 = !p15;
            p17 = v119;
          } else {
            p17 = v118;
          }
          p18 = p17;
        }
        case 3u: {
          if p14 {
            p16 = p14;
          } else {
            p16 = p15;
          }
          p18 = p16;
        }
        default: {
          let v120 = !p14;
          p18 = v120;
        }
      }
      if p18 {
        p19 = 1u;
      } else {
        p19 = 0u;
      }
      let v121 = p2 * 8u;
      let v122 = v121 & 31u;
      let v123 = 255u << v122;
      let v124 = ~v123;
      let v125 = p1 & v124;
      let v126 = p19 << v122;
      let v127 = v126 & v123;
      let v128 = v125 | v127;
      p20 = v128;
      continuing {
        v129 = p2 + 1u;
        p1 = p20;
        p2 = v129;
      }
    }
    IO[(v38 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
