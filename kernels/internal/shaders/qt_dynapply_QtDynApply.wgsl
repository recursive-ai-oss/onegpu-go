var<private> kErfInv: array<f32, 80>;
@group(0) @binding(4) var<uniform> da: array<vec4<u32>, 2>;
@group(0) @binding(0) var<storage, read_write> AX: array<u32>;
@group(0) @binding(1) var<storage, read_write> AO: array<u32>;
@group(0) @binding(2) var<storage, read_write> AS: array<u32>;
@group(0) @binding(3) var<storage, read_write> AZ: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn QtDynApply(@builtin(workgroup_id) a_QtDynApply_gid: vec3<u32>, @builtin(local_invocation_id) a_QtDynApply_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: bool;
  var p5: bool;
  var p6: bool;
  var p7: u32;
  var p8: u32;
  var p9: u32;
  var p10: i32;
  var p11: u32;
  var p12: bool;
  var p13: bool;
  var p14: bool;
  var p15: u32;
  var p16: i32;
  var p17: u32;
  var p18: bool;
  var p19: u32;
  var p20: u32;
  var p21: f32;
  var p22: bool;
  var p23: u32;
  var p24: u32;
  var v56: u32;
  var v147: u32;
  let v24 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v24;
  let v25 = a_QtDynApply_gid;
  let v26 = a_QtDynApply_tid;
  loop {
    let v27 = da[0][1];
    let v28 = v25[1];
    let v29 = v28 * v27;
    let v30 = v25[0];
    let v31 = v29 + v30;
    let v32 = v31 * 256u;
    let v33 = v26[0];
    let v34 = v32 + v33;
    let v35 = da[0][3];
    let v36 = v35 / 4u;
    let v37 = v34 + v36;
    let v38 = v37 * 4u;
    let v39 = da[0][0];
    let v40 = v35 + v39;
    let v41 = (v38 >= v40);
    if v41 {
      break;
    }
    let v42 = da[1][0];
    let v43 = v42 * 4u;
    let v44 = v43 >> 2u;
    let v45 = AS[(v44 * 4u) >> 2u];
    let v46 = bitcast<f32>(v45);
    let v47 = da[1][1];
    loop {
      let v48 = v47 >> 2u;
      let v49 = v48 * 4u;
      let v50 = v49 >> 2u;
      let v51 = AZ[(v50 * 4u) >> 2u];
      let v52 = v47 & 3u;
      let v53 = v52 * 8u;
      let v54 = v53 & 31u;
      let v55 = v51 >> v54;
      v56 = v55 & 255u;
      break;
    }
    let v57 = f32(v56);
    let v58 = v38 >> 2u;
    let v59 = AO[(v58 * 4u) >> 2u];
    p1 = v59;
    p2 = 0u;
    loop {
      let v60 = (p2 < 4u);
      if !(v60) {
        break;
      }
      let v61 = v38 + p2;
      let v62 = i32(v61);
      let v63 = i32(v35);
      let v64 = v62 - v63;
      let v65 = (v64 < 0i);
      if v65 {
        p3 = v65;
      } else {
        let v66 = i32(v39);
        let v67 = (v64 >= v66);
        p3 = v67;
      }
      if p3 {
        p24 = p1;
        continue;
      }
      let v68 = da[0][2];
      let v69 = u32(v64);
      let v70 = v68 + v69;
      let v71 = v70 * 4u;
      let v72 = v71 >> 2u;
      let v73 = AX[(v72 * 4u) >> 2u];
      let v74 = bitcast<f32>(v73);
      loop {
        let v75 = v73 >> 23u;
        let v76 = v75 & 255u;
        let v77 = v45 >> 23u;
        let v78 = v77 & 255u;
        let v79 = (v76 == 0u);
        if v79 {
          p4 = v79;
        } else {
          let v80 = (v76 == 255u);
          p4 = v80;
        }
        if p4 {
          p5 = p4;
        } else {
          let v81 = (v78 == 0u);
          p5 = v81;
        }
        if p5 {
          p6 = p5;
        } else {
          let v82 = (v78 == 255u);
          p6 = v82;
        }
        if p6 {
          let v83 = v74 / v46;
          p21 = v83;
          break;
        }
        let v84 = v73 & 8388607u;
        let v85 = v84 | 8388608u;
        let v86 = v45 & 8388607u;
        let v87 = v86 | 8388608u;
        p7 = 0u;
        p8 = v85;
        p9 = 0u;
        loop {
          let v88 = (p9 < 27u);
          if !(v88) {
            break;
          }
          let v89 = p7 << 1u;
          let v90 = (p8 >= v87);
          if v90 {
            let v91 = v89 | 1u;
            let v92 = p8 - v87;
            p19 = v91;
            p20 = v92;
          } else {
            p19 = v89;
            p20 = p8;
          }
          let v93 = p20 << 1u;
          continuing {
            let v94 = p9 + 1u;
            p7 = p19;
            p8 = v93;
            p9 = v94;
          }
        }
        let v95 = i32(v76);
        let v96 = i32(v78);
        let v97 = v95 - v96;
        let v98 = v97 + 127i;
        let v99 = (p7 >= 67108864u);
        if v99 {
          p10 = v98;
          p11 = 3u;
        } else {
          let v100 = v98 - 1i;
          p10 = v100;
          p11 = 2u;
        }
        let v101 = p11 & 31u;
        let v102 = p7 >> v101;
        let v103 = 1u << v101;
        let v104 = v103 - 1u;
        let v105 = p7 & v104;
        let v106 = p11 - 1u;
        let v107 = v106 & 31u;
        let v108 = 1u << v107;
        let v109 = (v105 > v108);
        if v109 {
          p14 = v109;
        } else {
          let v110 = (v105 == v108);
          if v110 {
            let v111 = (p8 != 0u);
            if v111 {
              p12 = v111;
            } else {
              let v112 = v102 & 1u;
              let v113 = (v112 != 0u);
              p12 = v113;
            }
            p13 = p12;
          } else {
            p13 = v110;
          }
          p14 = p13;
        }
        if p14 {
          let v114 = v102 + 1u;
          p15 = v114;
        } else {
          p15 = v102;
        }
        let v115 = (p15 == 16777216u);
        if v115 {
          let v116 = p10 + 1i;
          p16 = v116;
          p17 = 8388608u;
        } else {
          p16 = p10;
          p17 = p15;
        }
        let v117 = (p16 <= 0i);
        if v117 {
          p18 = v117;
        } else {
          let v118 = (p16 >= 255i);
          p18 = v118;
        }
        if p18 {
          let v119 = v74 / v46;
          p21 = v119;
          break;
        }
        let v120 = v73 ^ v45;
        let v121 = v120 & 2147483648u;
        let v122 = u32(p16);
        let v123 = v122 << 23u;
        let v124 = v121 | v123;
        let v125 = p17 & 8388607u;
        let v126 = v124 | v125;
        let v127 = bitcast<f32>(v126);
        p21 = v127;
        break;
      }
      let v128 = round(p21);
      let v129 = v128 + v57;
      let v130 = bitcast<u32>(v129);
      let v131 = v130 & 2139095040u;
      let v132 = (v131 == 2139095040u);
      if v132 {
        let v133 = v130 & 8388607u;
        let v134 = (v133 != 0u);
        p22 = v134;
      } else {
        p22 = v132;
      }
      let v135 = !p22;
      if v135 {
        let v136 = max(v129, 0.0f);
        let v137 = min(v136, 255.0f);
        let v138 = u32(v137);
        p23 = v138;
      } else {
        p23 = 0u;
      }
      let v139 = p2 * 8u;
      let v140 = v139 & 31u;
      let v141 = 255u << v140;
      let v142 = ~v141;
      let v143 = p1 & v142;
      let v144 = p23 << v140;
      let v145 = v144 & v141;
      let v146 = v143 | v145;
      p24 = v146;
      continuing {
        v147 = p2 + 1u;
        p1 = p24;
        p2 = v147;
      }
    }
    AO[(v58 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
