var<private> kErfInv: array<f32, 80>;
@group(0) @binding(5) var<uniform> ip: array<vec4<u32>, 7>;
@group(0) @binding(0) var<storage, read_write> IX: array<u32>;
@group(0) @binding(1) var<storage, read_write> IW: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;
@group(0) @binding(3) var<storage, read_write> IXZ: array<u32>;
@group(0) @binding(4) var<storage, read_write> IWZ: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn CiDirect(@builtin(workgroup_id) a_CiDirect_gid: vec3<u32>, @builtin(local_invocation_id) a_CiDirect_tid: vec3<u32>) {
  var p1: i32;
  var p2: i32;
  var p3: u32;
  var p4: i32;
  var p5: i32;
  var p6: i32;
  var p7: u32;
  var p8: i32;
  var p9: u32;
  var p10: bool;
  var p11: i32;
  var p12: u32;
  var p13: bool;
  var p14: i32;
  var p15: i32;
  var p16: i32;
  var p17: i32;
  var v52: u32;
  var v74: u32;
  var v144: u32;
  var v163: u32;
  var v172: u32;
  var v173: u32;
  let v17 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v17;
  let v18 = a_CiDirect_gid;
  let v19 = a_CiDirect_tid;
  loop {
    let v20 = ip[0][3];
    let v21 = v18[1];
    let v22 = v21 * v20;
    let v23 = v18[0];
    let v24 = v22 + v23;
    let v25 = v24 * 256u;
    let v26 = v19[0];
    let v27 = v25 + v26;
    let v28 = ip[0][0];
    let v29 = (v27 >= v28);
    if v29 {
      break;
    }
    let v30 = ip[4][2];
    let v31 = v27 % v30;
    let v32 = v27 / v30;
    let v33 = ip[4][1];
    let v34 = v32 % v33;
    let v35 = v32 / v33;
    let v36 = ip[1][3];
    let v37 = v35 % v36;
    let v38 = v35 / v36;
    let v39 = ip[4][3];
    let v40 = v39 & 1u;
    let v41 = (v40 != 0u);
    if v41 {
      let v42 = ip[0][1];
      let v43 = ip[5][3];
      loop {
        loop {
          let v44 = v43 >> 2u;
          let v45 = v44 * 4u;
          let v46 = v45 >> 2u;
          let v47 = IXZ[(v46 * 4u) >> 2u];
          let v48 = v43 & 3u;
          let v49 = v48 * 8u;
          let v50 = v49 & 31u;
          let v51 = v47 >> v50;
          v52 = v51 & 255u;
          break;
        }
        let v53 = (v42 == 7u);
        if v53 {
          let v54 = v52 << 24u;
          let v55 = i32(v54);
          let v56 = v55 >> (u32(24i));
          p1 = v56;
          break;
        }
        let v57 = i32(v52);
        p1 = v57;
        break;
      }
      p2 = p1;
    } else {
      p2 = 0i;
    }
    let v58 = v39 & 2u;
    let v59 = (v58 != 0u);
    if v59 {
      let v60 = ip[0][2];
      let v61 = v39 & 4u;
      let v62 = (v61 != 0u);
      if v62 {
        let v63 = ip[6][0];
        let v64 = v63 + v37;
        p3 = v64;
      } else {
        let v65 = ip[6][0];
        p3 = v65;
      }
      loop {
        loop {
          let v66 = p3 >> 2u;
          let v67 = v66 * 4u;
          let v68 = v67 >> 2u;
          let v69 = IWZ[(v68 * 4u) >> 2u];
          let v70 = p3 & 3u;
          let v71 = v70 * 8u;
          let v72 = v71 & 31u;
          let v73 = v69 >> v72;
          v74 = v73 & 255u;
          break;
        }
        let v75 = (v60 == 7u);
        if v75 {
          let v76 = v74 << 24u;
          let v77 = i32(v76);
          let v78 = v77 >> (u32(24i));
          p4 = v78;
          break;
        }
        let v79 = i32(v74);
        p4 = v79;
        break;
      }
      p5 = p4;
    } else {
      p5 = 0i;
    }
    let v80 = ip[1][0];
    let v81 = ip[4][0];
    let v82 = v80 / v81;
    let v83 = v36 / v81;
    let v84 = v37 / v83;
    p6 = 0i;
    p7 = 0u;
    loop {
      let v85 = (p7 < v82);
      if !(v85) {
        break;
      }
      let v86 = ip[5][0];
      let v87 = v38 * v80;
      let v88 = v84 * v82;
      let v89 = v87 + v88;
      let v90 = v89 + p7;
      let v91 = ip[1][1];
      let v92 = v90 * v91;
      let v93 = ip[1][2];
      let v94 = v92 * v93;
      let v95 = v86 + v94;
      let v96 = ip[5][1];
      let v97 = v37 * v82;
      let v98 = v97 + p7;
      let v99 = ip[2][0];
      let v100 = v98 * v99;
      let v101 = ip[2][1];
      let v102 = v100 * v101;
      let v103 = v96 + v102;
      p8 = p6;
      p9 = 0u;
      loop {
        let v104 = (p9 < v99);
        if !(v104) {
          break;
        }
        let v105 = ip[2][2];
        let v106 = v34 * v105;
        let v107 = ip[3][0];
        let v108 = p9 * v107;
        let v109 = v106 + v108;
        let v110 = i32(v109);
        let v111 = ip[3][2];
        let v112 = i32(v111);
        let v113 = v110 - v112;
        let v114 = (v113 < 0i);
        if v114 {
          p10 = v114;
        } else {
          let v115 = i32(v91);
          let v116 = (v113 >= v115);
          p10 = v116;
        }
        if p10 {
          p17 = p8;
          continue;
        }
        p11 = p8;
        p12 = 0u;
        loop {
          let v117 = (p12 < v101);
          if !(v117) {
            break;
          }
          let v118 = ip[2][3];
          let v119 = v31 * v118;
          let v120 = ip[3][1];
          let v121 = p12 * v120;
          let v122 = v119 + v121;
          let v123 = i32(v122);
          let v124 = ip[3][3];
          let v125 = i32(v124);
          let v126 = v123 - v125;
          let v127 = (v126 < 0i);
          if v127 {
            p13 = v127;
          } else {
            let v128 = i32(v93);
            let v129 = (v126 >= v128);
            p13 = v129;
          }
          if p13 {
            p16 = p11;
            continue;
          }
          let v130 = ip[0][1];
          let v131 = u32(v113);
          let v132 = v131 * v93;
          let v133 = v95 + v132;
          let v134 = u32(v126);
          let v135 = v133 + v134;
          loop {
            loop {
              let v136 = v135 >> 2u;
              let v137 = v136 * 4u;
              let v138 = v137 >> 2u;
              let v139 = IX[(v138 * 4u) >> 2u];
              let v140 = v135 & 3u;
              let v141 = v140 * 8u;
              let v142 = v141 & 31u;
              let v143 = v139 >> v142;
              v144 = v143 & 255u;
              break;
            }
            let v145 = (v130 == 7u);
            if v145 {
              let v146 = v144 << 24u;
              let v147 = i32(v146);
              let v148 = v147 >> (u32(24i));
              p14 = v148;
              break;
            }
            let v149 = i32(v144);
            p14 = v149;
            break;
          }
          let v150 = p14 - p2;
          let v151 = ip[0][2];
          let v152 = p9 * v101;
          let v153 = v103 + v152;
          let v154 = v153 + p12;
          loop {
            loop {
              let v155 = v154 >> 2u;
              let v156 = v155 * 4u;
              let v157 = v156 >> 2u;
              let v158 = IW[(v157 * 4u) >> 2u];
              let v159 = v154 & 3u;
              let v160 = v159 * 8u;
              let v161 = v160 & 31u;
              let v162 = v158 >> v161;
              v163 = v162 & 255u;
              break;
            }
            let v164 = (v151 == 7u);
            if v164 {
              let v165 = v163 << 24u;
              let v166 = i32(v165);
              let v167 = v166 >> (u32(24i));
              p15 = v167;
              break;
            }
            let v168 = i32(v163);
            p15 = v168;
            break;
          }
          let v169 = p15 - p5;
          let v170 = v150 * v169;
          let v171 = p11 + v170;
          p16 = v171;
          continuing {
            v172 = p12 + 1u;
            p11 = p16;
            p12 = v172;
          }
        }
        p17 = p11;
        continuing {
          v173 = p9 + 1u;
          p8 = p17;
          p9 = v173;
        }
      }
      continuing {
        let v174 = p7 + 1u;
        p6 = p8;
        p7 = v174;
      }
    }
    let v175 = ip[5][2];
    let v176 = v175 + v27;
    let v177 = v176 * 4u;
    let v178 = v177 >> 2u;
    let v179 = u32(p6);
    IO[(v178 * 4u) >> 2u] = v179;
    break;
  }
  return;
}
