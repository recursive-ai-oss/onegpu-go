var<private> const_bits_ff800000: u32 = 0xff800000u;
var<private> kErfInv: array<f32, 80>;
@group(0) @binding(2) var<uniform> gl: array<vec4<u32>, 2>;
@group(0) @binding(0) var<storage, read_write> GX: array<u32>;
@group(0) @binding(1) var<storage, read_write> GO: array<u32>;
var<workgroup> gsh: array<f32, 256>;

@compute @workgroup_size(256, 1, 1)
fn PlGlobal(@builtin(workgroup_id) a_PlGlobal_gid: vec3<u32>, @builtin(local_invocation_id) a_PlGlobal_tid: vec3<u32>) {
  var p1: i32;
  var p2: u32;
  var p3: f32;
  var p4: u32;
  var p5: bool;
  var p6: u32;
  var p7: bool;
  var p8: bool;
  var p9: bool;
  var p10: f32;
  var p11: f32;
  var p12: f32;
  var p13: u32;
  var p14: f32;
  var p15: u32;
  var p16: bool;
  var p17: f32;
  var p18: bool;
  var p19: u32;
  var p20: bool;
  var p21: bool;
  var p22: u32;
  var p23: bool;
  var p24: bool;
  var p25: u32;
  var p26: u32;
  var p27: u32;
  var p28: u32;
  var p29: u32;
  var p30: f32;
  var p31: f32;
  var p32: bool;
  var p33: bool;
  var p34: u32;
  var p35: u32;
  var p36: f32;
  var p37: f32;
  var p38: bool;
  var p39: bool;
  var p40: f32;
  var p41: f32;
  let v41 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v41;
  let v42 = a_PlGlobal_gid;
  let v43 = a_PlGlobal_tid;
  let v44 = gl[0][2];
  let v45 = (v44 == 0u);
  if v45 {
    p1 = 1i;
  } else {
    p1 = 2i;
  }
  let v46 = u32(p1);
  let v47 = v42[1];
  let v48 = gl[1][2];
  let v49 = v47 * v48;
  let v50 = v42[0];
  let v51 = v49 + v50;
  let v52 = gl[1][1];
  let v53 = v52 / v46;
  let v54 = v51 + v53;
  let v55 = (v46 > 1u);
  if v55 {
    let v56 = v54 * 4u;
    let v57 = v56 >> 2u;
    let v58 = GO[(v57 * 4u) >> 2u];
    p2 = v58;
  } else {
    p2 = 0u;
  }
  let v59 = (v44 == 1u);
  if v59 {
    p3 = -65504.0f;
  } else {
    p3 = -3.4028234663852885981170418348451692544e38f;
  }
  p4 = p2;
  p5 = false;
  p6 = 0u;
  loop {
    let v60 = (p6 < v46);
    if !(v60) {
      break;
    }
    let v61 = v54 * v46;
    let v62 = v61 + p6;
    let v63 = i32(v62);
    let v64 = i32(v52);
    let v65 = v63 - v64;
    let v66 = (v65 >= 0i);
    if v66 {
      let v67 = gl[0][0];
      let v68 = i32(v67);
      let v69 = (v65 < v68);
      p8 = v69;
    } else {
      p8 = v66;
    }
    if p8 {
      p9 = true;
    } else {
      p9 = p5;
    }
    let v70 = gl[0][3];
    let v71 = (v70 == 0u);
    if v71 {
      p10 = -3.4028234663852885981170418348451692544e38f;
    } else {
      p10 = 0.0f;
    }
    if p8 {
      let v72 = gl[1][0];
      let v73 = u32(v65);
      let v74 = gl[0][1];
      let v75 = v73 * v74;
      let v76 = v72 + v75;
      if v71 {
        p11 = bitcast<f32>(const_bits_ff800000);
      } else {
        p11 = p10;
      }
      let v77 = v43[0];
      p12 = p11;
      p13 = v77;
      loop {
        let v78 = (p13 < v74);
        if !(v78) {
          break;
        }
        let v79 = v76 + p13;
        loop {
          if v59 {
            p32 = v59;
          } else {
            let v80 = (v44 == 2u);
            p32 = v80;
          }
          if p32 {
            p34 = 2u;
            break;
          }
          let v81 = (v44 == 6u);
          if v81 {
            p33 = v81;
          } else {
            let v82 = (v44 == 7u);
            p33 = v82;
          }
          if p33 {
            p34 = 1u;
            break;
          }
          let v83 = (v44 == 5u);
          if v83 {
            p34 = 8u;
            break;
          }
          p34 = 4u;
          break;
        }
        loop {
          let v84 = (p34 == 4u);
          if v84 {
            let v85 = v79 * 4u;
            let v86 = v85 >> 2u;
            let v87 = GX[(v86 * 4u) >> 2u];
            p35 = v87;
            break;
          }
          let v88 = (p34 == 2u);
          if v88 {
            let v89 = v79 >> 1u;
            let v90 = v89 * 4u;
            let v91 = v90 >> 2u;
            let v92 = GX[(v91 * 4u) >> 2u];
            let v93 = v79 & 1u;
            let v94 = v93 * 16u;
            let v95 = v94 & 31u;
            let v96 = v92 >> v95;
            let v97 = v96 & 65535u;
            p35 = v97;
            break;
          }
          let v98 = v79 >> 2u;
          let v99 = v98 * 4u;
          let v100 = v99 >> 2u;
          let v101 = GX[(v100 * 4u) >> 2u];
          let v102 = v79 & 3u;
          let v103 = v102 * 8u;
          let v104 = v103 & 31u;
          let v105 = v101 >> v104;
          let v106 = v105 & 255u;
          p35 = v106;
          break;
        }
        loop {
          if v59 {
            loop {
              let v107 = p35 & 32768u;
              let v108 = v107 << 16u;
              let v109 = p35 >> 10u;
              let v110 = v109 & 31u;
              let v111 = p35 & 1023u;
              let v112 = (v110 == 31u);
              if v112 {
                let v113 = v108 | 2139095040u;
                let v114 = v111 << 13u;
                let v115 = v113 | v114;
                let v116 = bitcast<f32>(v115);
                p36 = v116;
                break;
              }
              let v117 = (v110 == 0u);
              if v117 {
                let v118 = (v111 == 0u);
                if v118 {
                  let v119 = bitcast<f32>(v108);
                  p36 = v119;
                  break;
                }
                let v120 = f32(v111);
                let v121 = v120 * 5.9604645E-8f;
                let v122 = bitcast<u32>(v121);
                let v123 = v122 | v108;
                let v124 = bitcast<f32>(v123);
                p36 = v124;
                break;
              }
              let v125 = v110 + 112u;
              let v126 = v125 << 23u;
              let v127 = v108 | v126;
              let v128 = v111 << 13u;
              let v129 = v127 | v128;
              let v130 = bitcast<f32>(v129);
              p36 = v130;
              break;
            }
            p37 = p36;
            break;
          }
          let v131 = (v44 == 2u);
          if v131 {
            let v132 = p35 << 16u;
            let v133 = bitcast<f32>(v132);
            p37 = v133;
            break;
          }
          let v134 = bitcast<f32>(p35);
          p37 = v134;
          break;
        }
        if v71 {
          let v135 = bitcast<u32>(p37);
          let v136 = v135 & 2139095040u;
          let v137 = (v136 == 2139095040u);
          if v137 {
            let v138 = v135 & 8388607u;
            let v139 = (v138 != 0u);
            p38 = v139;
          } else {
            p38 = v137;
          }
          let v140 = !p38;
          if v140 {
            let v141 = (p37 > p12);
            p39 = v141;
          } else {
            p39 = v140;
          }
          if p39 {
            p40 = p37;
          } else {
            p40 = p12;
          }
          p41 = p40;
        } else {
          let v142 = p12 + p37;
          p41 = v142;
        }
        continuing {
          let v143 = p13 + 256u;
          p12 = p41;
          p13 = v143;
        }
      }
      p14 = p12;
    } else {
      p14 = p10;
    }
    let v144 = v43[0];
    gsh[v144] = p14;
    workgroupBarrier();
    p15 = 128u;
    loop {
      let v145 = (p15 > 0u);
      if !(v145) {
        break;
      }
      let v146 = (v144 < p15);
      if v146 {
        let v147 = gsh[v144];
        let v148 = v144 + p15;
        let v149 = gsh[v148];
        if v71 {
          let v150 = (v149 > v147);
          if v150 {
            p30 = v149;
          } else {
            p30 = v147;
          }
          p31 = p30;
        } else {
          let v151 = v147 + v149;
          p31 = v151;
        }
        gsh[v144] = p31;
      }
      workgroupBarrier();
      continuing {
        let v152 = p15 >> 1u;
        p15 = v152;
      }
    }
    let v153 = (v144 == 0u);
    if v153 {
      p16 = p8;
    } else {
      p16 = v153;
    }
    if p16 {
      let v154 = gsh[0];
      if v71 {
        let v155 = max(v154, p3);
        p17 = v155;
      } else {
        let v156 = gl[0][1];
        let v157 = f32(v156);
        let v158 = v154 / v157;
        p17 = v158;
      }
      loop {
        if v59 {
          loop {
            let v159 = bitcast<u32>(p17);
            let v160 = v159 >> 16u;
            let v161 = v160 & 32768u;
            let v162 = v159 & 2147483647u;
            let v163 = (v162 > 2139095040u);
            if v163 {
              let v164 = v161 | 32256u;
              p26 = v164;
              break;
            }
            let v165 = (v162 >= 1199566848u);
            if v165 {
              let v166 = v161 | 31744u;
              p26 = v166;
              break;
            }
            let v167 = (v162 < 855638017u);
            if v167 {
              p26 = v161;
              break;
            }
            let v168 = v162 >> 23u;
            let v169 = (v168 < 113u);
            if v169 {
              let v170 = v162 & 8388607u;
              let v171 = v170 | 8388608u;
              let v172 = 126u - v168;
              let v173 = v172 & 31u;
              let v174 = v171 >> v173;
              let v175 = 1u << v173;
              let v176 = v175 - 1u;
              let v177 = v171 & v176;
              let v178 = v172 - 1u;
              let v179 = v178 & 31u;
              let v180 = 1u << v179;
              let v181 = (v177 > v180);
              if v181 {
                p24 = v181;
              } else {
                let v182 = (v177 == v180);
                if v182 {
                  let v183 = v174 & 1u;
                  let v184 = (v183 != 0u);
                  p23 = v184;
                } else {
                  p23 = v182;
                }
                p24 = p23;
              }
              if p24 {
                let v185 = v174 + 1u;
                p25 = v185;
              } else {
                p25 = v174;
              }
              let v186 = v161 | p25;
              p26 = v186;
              break;
            }
            let v187 = v162 & 8388607u;
            let v188 = v168 - 112u;
            let v189 = v188 << 10u;
            let v190 = v187 >> 13u;
            let v191 = v189 | v190;
            let v192 = v187 & 8191u;
            let v193 = (v192 > 4096u);
            if v193 {
              p21 = v193;
            } else {
              let v194 = (v192 == 4096u);
              if v194 {
                let v195 = v191 & 1u;
                let v196 = (v195 != 0u);
                p20 = v196;
              } else {
                p20 = v194;
              }
              p21 = p20;
            }
            if p21 {
              let v197 = v191 + 1u;
              p22 = v197;
            } else {
              p22 = v191;
            }
            let v198 = v161 | p22;
            p26 = v198;
            break;
          }
          p27 = p26;
          break;
        }
        let v199 = (v44 == 2u);
        if v199 {
          loop {
            let v200 = bitcast<u32>(p17);
            let v201 = v200 & 2139095040u;
            let v202 = (v201 == 2139095040u);
            if v202 {
              let v203 = v200 & 8388607u;
              let v204 = (v203 != 0u);
              p18 = v204;
            } else {
              p18 = v202;
            }
            if p18 {
              let v205 = v200 >> 16u;
              let v206 = v205 | 64u;
              let v207 = v206 & 65535u;
              p19 = v207;
              break;
            }
            let v208 = v200 + 32767u;
            let v209 = v200 >> 16u;
            let v210 = v209 & 1u;
            let v211 = v208 + v210;
            let v212 = v211 >> 16u;
            p19 = v212;
            break;
          }
          p27 = p19;
          break;
        }
        let v213 = bitcast<u32>(p17);
        p27 = v213;
        break;
      }
      let v214 = (v46 == 1u);
      if v214 {
        p28 = p27;
      } else {
        let v215 = p6 * 16u;
        let v216 = v215 & 31u;
        let v217 = 65535u << v216;
        let v218 = ~v217;
        let v219 = p4 & v218;
        let v220 = p27 << v216;
        let v221 = v220 & v217;
        let v222 = v219 | v221;
        p28 = v222;
      }
      p29 = p28;
    } else {
      p29 = p4;
    }
    workgroupBarrier();
    continuing {
      let v223 = p6 + 1u;
      p4 = p29;
      p5 = p9;
      p6 = v223;
    }
  }
  let v224 = v43[0];
  let v225 = (v224 == 0u);
  if v225 {
    p7 = p5;
  } else {
    p7 = v225;
  }
  if p7 {
    let v226 = v54 * 4u;
    let v227 = v226 >> 2u;
    GO[(v227 * 4u) >> 2u] = p4;
  }
  return;
}
