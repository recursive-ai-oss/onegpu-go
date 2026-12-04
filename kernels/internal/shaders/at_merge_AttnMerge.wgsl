var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> kErfInv: array<f32, 80>;
@group(0) @binding(7) var<uniform> mp: array<vec4<u32>, 3>;
@group(0) @binding(3) var<storage, read_write> AO: array<atomic<u32>>;
@group(0) @binding(6) var<storage, read_write> AS: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn AttnMerge(@builtin(workgroup_id) a_AttnMerge_gid: vec3<u32>, @builtin(local_invocation_id) a_AttnMerge_tid: vec3<u32>) {
  var p1: f32;
  var p2: bool;
  var p3: u32;
  var p4: bool;
  var p5: f32;
  var p6: f32;
  var p7: u32;
  var p8: f32;
  var p9: f32;
  var p10: f32;
  var p11: f32;
  var p12: f32;
  var p13: bool;
  var p14: u32;
  var p15: bool;
  var p16: bool;
  var p17: u32;
  var p18: bool;
  var p19: bool;
  var p20: u32;
  var p21: u32;
  var p22: u32;
  var p23: f32;
  var p24: f32;
  var p25: bool;
  var p26: f32;
  var p27: bool;
  var v97: u32;
  let v27 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v27;
  let v28 = a_AttnMerge_gid;
  let v29 = a_AttnMerge_tid;
  loop {
    let v30 = v28[1];
    let v31 = mp[2][1];
    let v32 = v30 * v31;
    let v33 = v28[0];
    let v34 = v32 + v33;
    let v35 = v34 * 256u;
    let v36 = v29[0];
    let v37 = v35 + v36;
    let v38 = mp[0][1];
    let v39 = mp[0][2];
    let v40 = v38 * v39;
    let v41 = mp[0][3];
    let v42 = v40 * v41;
    let v43 = mp[1][0];
    let v44 = v42 * v43;
    let v45 = (v37 >= v44);
    if v45 {
      break;
    }
    let v46 = v37 % v43;
    let v47 = v37 / v43;
    let v48 = mp[0][0];
    let v49 = v48 >> 8u;
    let v50 = v49 & 255u;
    let v51 = v48 & 3u;
    let v52 = v43 + 2u;
    let v53 = v42 * v52;
    p1 = bitcast<f32>(const_bits_ff800000);
    p2 = false;
    p3 = 0u;
    loop {
      let v54 = (p3 < v50);
      if !(v54) {
        break;
      }
      let v55 = p3 * v53;
      let v56 = v47 * v52;
      let v57 = v55 + v56;
      let v58 = v57 * 4u;
      let v59 = v58 >> 2u;
      let v60 = AS[(v59 * 4u) >> 2u];
      let v61 = bitcast<f32>(v60);
      let v62 = v60 & 2139095040u;
      let v63 = (v62 == 2139095040u);
      if v63 {
        let v64 = v60 & 8388607u;
        let v65 = (v64 != 0u);
        p25 = v65;
      } else {
        p25 = v63;
      }
      if p25 {
        p26 = p1;
        p27 = true;
      } else {
        let v66 = max(p1, v61);
        p26 = v66;
        p27 = p2;
      }
      continuing {
        let v67 = p3 + 1u;
        p1 = p26;
        p2 = p27;
        p3 = v67;
      }
    }
    let v68 = !p2;
    if v68 {
      let v69 = bitcast<u32>(p1);
      let v70 = (v69 != 4286578688u);
      p4 = v70;
    } else {
      p4 = v68;
    }
    if p4 {
      p5 = 0.0f;
      p6 = 0.0f;
      p7 = 0u;
      loop {
        let v71 = (p7 < v50);
        if !(v71) {
          break;
        }
        let v72 = p7 * v53;
        let v73 = v47 * v52;
        let v74 = v72 + v73;
        let v75 = v74 * 4u;
        let v76 = v75 >> 2u;
        let v77 = AS[(v76 * 4u) >> 2u];
        let v78 = bitcast<f32>(v77);
        let v79 = (v77 == 4286578688u);
        if v79 {
          p23 = p5;
          p24 = p6;
          continue;
        }
        let v80 = v78 - p1;
        let v81 = exp(v80);
        let v82 = v74 + 1u;
        let v83 = v82 * 4u;
        let v84 = v83 >> 2u;
        let v85 = AS[(v84 * 4u) >> 2u];
        let v86 = bitcast<f32>(v85);
        let v87 = v81 * v86;
        let v88 = v74 + 2u;
        let v89 = v88 + v46;
        let v90 = v89 * 4u;
        let v91 = v90 >> 2u;
        let v92 = AS[(v91 * 4u) >> 2u];
        let v93 = bitcast<f32>(v92);
        let v94 = v81 * v93;
        let v95 = p5 + v87;
        let v96 = p6 + v94;
        p23 = v95;
        p24 = v96;
        continuing {
          v97 = p7 + 1u;
          p5 = p23;
          p6 = p24;
          p7 = v97;
        }
      }
      p8 = p5;
      p9 = p6;
    } else {
      p8 = 0.0f;
      p9 = 0.0f;
    }
    if v68 {
      let v98 = (p8 == 0.0f);
      if v98 {
        let v99 = v48 & 32u;
        let v100 = (v99 != 0u);
        if v100 {
          p10 = 0.0f;
        } else {
          p10 = bitcast<f32>(const_bits_7fc00000);
        }
        p11 = p10;
      } else {
        let v101 = p9 / p8;
        p11 = v101;
      }
      p12 = p11;
    } else {
      p12 = bitcast<f32>(const_bits_7fc00000);
    }
    let v102 = v47 / v41;
    let v103 = v47 % v41;
    let v104 = v102 / v39;
    let v105 = v102 % v39;
    let v106 = mp[1][1];
    let v107 = mp[1][2];
    let v108 = v104 * v107;
    let v109 = v106 + v108;
    let v110 = mp[1][3];
    let v111 = v105 * v110;
    let v112 = v109 + v111;
    let v113 = mp[2][0];
    let v114 = v103 * v113;
    let v115 = v112 + v114;
    let v116 = v115 + v46;
    let v117 = (v51 == 0u);
    if v117 {
      let v118 = v116 * 4u;
      let v119 = v118 >> 2u;
      let v120 = bitcast<u32>(p12);
      atomicStore(&AO[(v119 * 4u) >> 2u], v120);
    } else {
      loop {
        let v121 = (v51 == 1u);
        if v121 {
          loop {
            let v122 = bitcast<u32>(p12);
            let v123 = v122 >> 16u;
            let v124 = v123 & 32768u;
            let v125 = v122 & 2147483647u;
            let v126 = (v125 > 2139095040u);
            if v126 {
              let v127 = v124 | 32256u;
              p21 = v127;
              break;
            }
            let v128 = (v125 >= 1199566848u);
            if v128 {
              let v129 = v124 | 31744u;
              p21 = v129;
              break;
            }
            let v130 = (v125 < 855638017u);
            if v130 {
              p21 = v124;
              break;
            }
            let v131 = v125 >> 23u;
            let v132 = (v131 < 113u);
            if v132 {
              let v133 = v125 & 8388607u;
              let v134 = v133 | 8388608u;
              let v135 = 126u - v131;
              let v136 = v135 & 31u;
              let v137 = v134 >> v136;
              let v138 = 1u << v136;
              let v139 = v138 - 1u;
              let v140 = v134 & v139;
              let v141 = v135 - 1u;
              let v142 = v141 & 31u;
              let v143 = 1u << v142;
              let v144 = (v140 > v143);
              if v144 {
                p19 = v144;
              } else {
                let v145 = (v140 == v143);
                if v145 {
                  let v146 = v137 & 1u;
                  let v147 = (v146 != 0u);
                  p18 = v147;
                } else {
                  p18 = v145;
                }
                p19 = p18;
              }
              if p19 {
                let v148 = v137 + 1u;
                p20 = v148;
              } else {
                p20 = v137;
              }
              let v149 = v124 | p20;
              p21 = v149;
              break;
            }
            let v150 = v125 & 8388607u;
            let v151 = v131 - 112u;
            let v152 = v151 << 10u;
            let v153 = v150 >> 13u;
            let v154 = v152 | v153;
            let v155 = v150 & 8191u;
            let v156 = (v155 > 4096u);
            if v156 {
              p16 = v156;
            } else {
              let v157 = (v155 == 4096u);
              if v157 {
                let v158 = v154 & 1u;
                let v159 = (v158 != 0u);
                p15 = v159;
              } else {
                p15 = v157;
              }
              p16 = p15;
            }
            if p16 {
              let v160 = v154 + 1u;
              p17 = v160;
            } else {
              p17 = v154;
            }
            let v161 = v124 | p17;
            p21 = v161;
            break;
          }
          p22 = p21;
          break;
        }
        let v162 = (v51 == 2u);
        if v162 {
          loop {
            let v163 = bitcast<u32>(p12);
            let v164 = v163 & 2139095040u;
            let v165 = (v164 == 2139095040u);
            if v165 {
              let v166 = v163 & 8388607u;
              let v167 = (v166 != 0u);
              p13 = v167;
            } else {
              p13 = v165;
            }
            if p13 {
              let v168 = v163 >> 16u;
              let v169 = v168 | 64u;
              let v170 = v169 & 65535u;
              p14 = v170;
              break;
            }
            let v171 = v163 + 32767u;
            let v172 = v163 >> 16u;
            let v173 = v172 & 1u;
            let v174 = v171 + v173;
            let v175 = v174 >> 16u;
            p14 = v175;
            break;
          }
          p22 = p14;
          break;
        }
        let v176 = bitcast<u32>(p12);
        p22 = v176;
        break;
      }
      let v177 = v116 & 1u;
      let v178 = v177 * 16u;
      let v179 = v116 >> 1u;
      let v180 = v179 * 4u;
      let v181 = v180 >> 2u;
      let v182 = v178 & 31u;
      let v183 = 65535u << v182;
      let v184 = ~v183;
      let v185 = atomicAnd(&AO[(v181 * 4u) >> 2u], v184);
      let v186 = p22 & 65535u;
      let v187 = v186 << v182;
      let v188 = atomicOr(&AO[(v181 * 4u) >> 2u], v187);
    }
    break;
  }
  return;
}
