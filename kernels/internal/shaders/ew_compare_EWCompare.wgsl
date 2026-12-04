var<private> kErfInv: array<f32, 80>;
@group(0) @binding(3) var<uniform> cp: array<vec4<u32>, 7>;
@group(0) @binding(0) var<storage, read_write> CA: array<u32>;
@group(0) @binding(1) var<storage, read_write> CB: array<u32>;
@group(0) @binding(2) var<storage, read_write> CO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn EWCompare(@builtin(workgroup_id) a_EWCompare_gid: vec3<u32>, @builtin(local_invocation_id) a_EWCompare_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: i32;
  var p8: bool;
  var p9: bool;
  var p10: u32;
  var p11: u32;
  var p12: f32;
  var p13: f32;
  var p14: bool;
  var p15: bool;
  var p16: u32;
  var p17: u32;
  var p18: f32;
  var p19: f32;
  var p20: bool;
  var p21: bool;
  var p22: bool;
  var p23: bool;
  var p24: bool;
  var p25: u32;
  var p26: u32;
  var v69: bool;
  var v206: u32;
  let v26 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v26;
  let v27 = a_EWCompare_gid;
  let v28 = a_EWCompare_tid;
  loop {
    let v29 = cp[1][2];
    let v30 = v27[1];
    let v31 = v30 * v29;
    let v32 = v27[0];
    let v33 = v31 + v32;
    let v34 = v33 * 256u;
    let v35 = v28[0];
    let v36 = v34 + v35;
    let v37 = cp[0][3];
    let v38 = v37 / 4u;
    let v39 = v36 + v38;
    let v40 = v39 * 4u;
    let v41 = cp[0][0];
    let v42 = v37 + v41;
    let v43 = (v40 >= v42);
    if v43 {
      break;
    }
    let v44 = v40 >> 2u;
    let v45 = CO[(v44 * 4u) >> 2u];
    p1 = v45;
    p2 = 0u;
    loop {
      let v46 = (p2 < 4u);
      if !(v46) {
        break;
      }
      let v47 = v40 + p2;
      let v48 = i32(v47);
      let v49 = i32(v37);
      let v50 = v48 - v49;
      let v51 = (v50 < 0i);
      if v51 {
        p3 = v51;
      } else {
        let v52 = i32(v41);
        let v53 = (v50 >= v52);
        p3 = v53;
      }
      if p3 {
        p26 = p1;
        continue;
      }
      let v54 = u32(v50);
      let v55 = cp[0][1];
      let v56 = cp[0][2];
      p4 = v54;
      p5 = v55;
      p6 = v56;
      p7 = 5i;
      loop {
        let v57 = (p7 >= 0i);
        if !(v57) {
          break;
        }
        let v58 = cp[((u32(p7)) * 4u + 32u) >> 4u][(((u32(p7)) * 4u + 32u) >> 2u) & 3u];
        let v59 = p4 % v58;
        let v60 = p4 / v58;
        let v61 = cp[((u32(p7)) * 4u + 56u) >> 4u][(((u32(p7)) * 4u + 56u) >> 2u) & 3u];
        let v62 = v59 * v61;
        let v63 = p5 + v62;
        let v64 = cp[((u32(p7)) * 4u + 80u) >> 4u][(((u32(p7)) * 4u + 80u) >> 2u) & 3u];
        let v65 = v59 * v64;
        let v66 = p6 + v65;
        continuing {
          let v67 = p7 - 1i;
          p4 = v60;
          p5 = v63;
          p6 = v66;
          p7 = v67;
        }
      }
      let v68 = cp[1][1];
      loop {
        v69 = (v68 == 1u);
        if v69 {
          p8 = v69;
        } else {
          let v70 = (v68 == 2u);
          p8 = v70;
        }
        if p8 {
          p10 = 2u;
          break;
        }
        let v71 = (v68 == 6u);
        if v71 {
          p9 = v71;
        } else {
          let v72 = (v68 == 7u);
          p9 = v72;
        }
        if p9 {
          p10 = 1u;
          break;
        }
        let v73 = (v68 == 5u);
        if v73 {
          p10 = 8u;
          break;
        }
        p10 = 4u;
        break;
      }
      loop {
        let v74 = (p10 == 4u);
        if v74 {
          let v75 = p5 * 4u;
          let v76 = v75 >> 2u;
          let v77 = CA[(v76 * 4u) >> 2u];
          p11 = v77;
          break;
        }
        let v78 = (p10 == 2u);
        if v78 {
          let v79 = p5 >> 1u;
          let v80 = v79 * 4u;
          let v81 = v80 >> 2u;
          let v82 = CA[(v81 * 4u) >> 2u];
          let v83 = p5 & 1u;
          let v84 = v83 * 16u;
          let v85 = v84 & 31u;
          let v86 = v82 >> v85;
          let v87 = v86 & 65535u;
          p11 = v87;
          break;
        }
        let v88 = p5 >> 2u;
        let v89 = v88 * 4u;
        let v90 = v89 >> 2u;
        let v91 = CA[(v90 * 4u) >> 2u];
        let v92 = p5 & 3u;
        let v93 = v92 * 8u;
        let v94 = v93 & 31u;
        let v95 = v91 >> v94;
        let v96 = v95 & 255u;
        p11 = v96;
        break;
      }
      loop {
        if v69 {
          loop {
            let v97 = p11 & 32768u;
            let v98 = v97 << 16u;
            let v99 = p11 >> 10u;
            let v100 = v99 & 31u;
            let v101 = p11 & 1023u;
            let v102 = (v100 == 31u);
            if v102 {
              let v103 = v98 | 2139095040u;
              let v104 = v101 << 13u;
              let v105 = v103 | v104;
              let v106 = bitcast<f32>(v105);
              p12 = v106;
              break;
            }
            let v107 = (v100 == 0u);
            if v107 {
              let v108 = (v101 == 0u);
              if v108 {
                let v109 = bitcast<f32>(v98);
                p12 = v109;
                break;
              }
              let v110 = f32(v101);
              let v111 = v110 * 5.9604645E-8f;
              let v112 = bitcast<u32>(v111);
              let v113 = v112 | v98;
              let v114 = bitcast<f32>(v113);
              p12 = v114;
              break;
            }
            let v115 = v100 + 112u;
            let v116 = v115 << 23u;
            let v117 = v98 | v116;
            let v118 = v101 << 13u;
            let v119 = v117 | v118;
            let v120 = bitcast<f32>(v119);
            p12 = v120;
            break;
          }
          p13 = p12;
          break;
        }
        let v121 = (v68 == 2u);
        if v121 {
          let v122 = p11 << 16u;
          let v123 = bitcast<f32>(v122);
          p13 = v123;
          break;
        }
        let v124 = bitcast<f32>(p11);
        p13 = v124;
        break;
      }
      loop {
        if v69 {
          p14 = v69;
        } else {
          let v125 = (v68 == 2u);
          p14 = v125;
        }
        if p14 {
          p16 = 2u;
          break;
        }
        let v126 = (v68 == 6u);
        if v126 {
          p15 = v126;
        } else {
          let v127 = (v68 == 7u);
          p15 = v127;
        }
        if p15 {
          p16 = 1u;
          break;
        }
        let v128 = (v68 == 5u);
        if v128 {
          p16 = 8u;
          break;
        }
        p16 = 4u;
        break;
      }
      loop {
        let v129 = (p16 == 4u);
        if v129 {
          let v130 = p6 * 4u;
          let v131 = v130 >> 2u;
          let v132 = CB[(v131 * 4u) >> 2u];
          p17 = v132;
          break;
        }
        let v133 = (p16 == 2u);
        if v133 {
          let v134 = p6 >> 1u;
          let v135 = v134 * 4u;
          let v136 = v135 >> 2u;
          let v137 = CB[(v136 * 4u) >> 2u];
          let v138 = p6 & 1u;
          let v139 = v138 * 16u;
          let v140 = v139 & 31u;
          let v141 = v137 >> v140;
          let v142 = v141 & 65535u;
          p17 = v142;
          break;
        }
        let v143 = p6 >> 2u;
        let v144 = v143 * 4u;
        let v145 = v144 >> 2u;
        let v146 = CB[(v145 * 4u) >> 2u];
        let v147 = p6 & 3u;
        let v148 = v147 * 8u;
        let v149 = v148 & 31u;
        let v150 = v146 >> v149;
        let v151 = v150 & 255u;
        p17 = v151;
        break;
      }
      loop {
        if v69 {
          loop {
            let v152 = p17 & 32768u;
            let v153 = v152 << 16u;
            let v154 = p17 >> 10u;
            let v155 = v154 & 31u;
            let v156 = p17 & 1023u;
            let v157 = (v155 == 31u);
            if v157 {
              let v158 = v153 | 2139095040u;
              let v159 = v156 << 13u;
              let v160 = v158 | v159;
              let v161 = bitcast<f32>(v160);
              p18 = v161;
              break;
            }
            let v162 = (v155 == 0u);
            if v162 {
              let v163 = (v156 == 0u);
              if v163 {
                let v164 = bitcast<f32>(v153);
                p18 = v164;
                break;
              }
              let v165 = f32(v156);
              let v166 = v165 * 5.9604645E-8f;
              let v167 = bitcast<u32>(v166);
              let v168 = v167 | v153;
              let v169 = bitcast<f32>(v168);
              p18 = v169;
              break;
            }
            let v170 = v155 + 112u;
            let v171 = v170 << 23u;
            let v172 = v153 | v171;
            let v173 = v156 << 13u;
            let v174 = v172 | v173;
            let v175 = bitcast<f32>(v174);
            p18 = v175;
            break;
          }
          p19 = p18;
          break;
        }
        let v176 = (v68 == 2u);
        if v176 {
          let v177 = p17 << 16u;
          let v178 = bitcast<f32>(v177);
          p19 = v178;
          break;
        }
        let v179 = bitcast<f32>(p17);
        p19 = v179;
        break;
      }
      let v180 = bitcast<u32>(p13);
      let v181 = v180 & 2139095040u;
      let v182 = (v181 == 2139095040u);
      if v182 {
        let v183 = v180 & 8388607u;
        let v184 = (v183 != 0u);
        p20 = v184;
      } else {
        p20 = v182;
      }
      let v185 = !p20;
      if v185 {
        let v186 = bitcast<u32>(p19);
        let v187 = v186 & 2139095040u;
        let v188 = (v187 == 2139095040u);
        if v188 {
          let v189 = v186 & 8388607u;
          let v190 = (v189 != 0u);
          p21 = v190;
        } else {
          p21 = v188;
        }
        let v191 = !p21;
        p22 = v191;
      } else {
        p22 = v185;
      }
      if p22 {
        let v192 = cp[1][0];
        switch v192 {
          case 0u: {
            let v193 = (p13 == p19);
            p23 = v193;
          }
          case 1u: {
            let v194 = (p13 < p19);
            p23 = v194;
          }
          case 2u: {
            let v195 = (p13 > p19);
            p23 = v195;
          }
          case 3u: {
            let v196 = (p13 <= p19);
            p23 = v196;
          }
          default: {
            let v197 = (p13 >= p19);
            p23 = v197;
          }
        }
        p24 = p23;
      } else {
        p24 = false;
      }
      if p24 {
        p25 = 1u;
      } else {
        p25 = 0u;
      }
      let v198 = p2 * 8u;
      let v199 = v198 & 31u;
      let v200 = 255u << v199;
      let v201 = ~v200;
      let v202 = p1 & v201;
      let v203 = p25 << v199;
      let v204 = v203 & v200;
      let v205 = v202 | v204;
      p26 = v205;
      continuing {
        v206 = p2 + 1u;
        p1 = p26;
        p2 = v206;
      }
    }
    CO[(v44 * 4u) >> 2u] = p1;
    break;
  }
  return;
}
