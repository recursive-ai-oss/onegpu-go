var<private> const_bits_ff800000: u32 = 0xff800000u;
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
  let v41 = a_PlGlobal_gid;
  let v42 = a_PlGlobal_tid;
  let v43 = gl[0][2];
  let v44 = (v43 == 0u);
  if v44 {
    p1 = 1i;
  } else {
    p1 = 2i;
  }
  let v45 = u32(p1);
  let v46 = v41[1];
  let v47 = gl[1][2];
  let v48 = v46 * v47;
  let v49 = v41[0];
  let v50 = v48 + v49;
  let v51 = gl[1][1];
  let v52 = v51 / v45;
  let v53 = v50 + v52;
  let v54 = (v45 > 1u);
  if v54 {
    let v55 = v53 * 4u;
    let v56 = v55 >> 2u;
    let v57 = GO[(v56 * 4u) >> 2u];
    p2 = v57;
  } else {
    p2 = 0u;
  }
  let v58 = (v43 == 1u);
  if v58 {
    p3 = -65504.0f;
  } else {
    p3 = -3.4028234663852885981170418348451692544e38f;
  }
  p4 = p2;
  p5 = false;
  p6 = 0u;
  loop {
    let v59 = (p6 < v45);
    if !(v59) {
      break;
    }
    let v60 = v53 * v45;
    let v61 = v60 + p6;
    let v62 = i32(v61);
    let v63 = i32(v51);
    let v64 = v62 - v63;
    let v65 = (v64 >= 0i);
    if v65 {
      let v66 = gl[0][0];
      let v67 = i32(v66);
      let v68 = (v64 < v67);
      p8 = v68;
    } else {
      p8 = v65;
    }
    if p8 {
      p9 = true;
    } else {
      p9 = p5;
    }
    let v69 = gl[0][3];
    let v70 = (v69 == 0u);
    if v70 {
      p10 = -3.4028234663852885981170418348451692544e38f;
    } else {
      p10 = 0.0f;
    }
    if p8 {
      let v71 = gl[1][0];
      let v72 = u32(v64);
      let v73 = gl[0][1];
      let v74 = v72 * v73;
      let v75 = v71 + v74;
      if v70 {
        p11 = bitcast<f32>(const_bits_ff800000);
      } else {
        p11 = p10;
      }
      let v76 = v42[0];
      p12 = p11;
      p13 = v76;
      loop {
        let v77 = (p13 < v73);
        if !(v77) {
          break;
        }
        let v78 = v75 + p13;
        loop {
          if v58 {
            p32 = v58;
          } else {
            let v79 = (v43 == 2u);
            p32 = v79;
          }
          if p32 {
            p34 = 2u;
            break;
          }
          let v80 = (v43 == 6u);
          if v80 {
            p33 = v80;
          } else {
            let v81 = (v43 == 7u);
            p33 = v81;
          }
          if p33 {
            p34 = 1u;
            break;
          }
          let v82 = (v43 == 5u);
          if v82 {
            p34 = 8u;
            break;
          }
          p34 = 4u;
          break;
        }
        loop {
          let v83 = (p34 == 4u);
          if v83 {
            let v84 = v78 * 4u;
            let v85 = v84 >> 2u;
            let v86 = GX[(v85 * 4u) >> 2u];
            p35 = v86;
            break;
          }
          let v87 = (p34 == 2u);
          if v87 {
            let v88 = v78 >> 1u;
            let v89 = v88 * 4u;
            let v90 = v89 >> 2u;
            let v91 = GX[(v90 * 4u) >> 2u];
            let v92 = v78 & 1u;
            let v93 = v92 * 16u;
            let v94 = v93 & 31u;
            let v95 = v91 >> v94;
            let v96 = v95 & 65535u;
            p35 = v96;
            break;
          }
          let v97 = v78 >> 2u;
          let v98 = v97 * 4u;
          let v99 = v98 >> 2u;
          let v100 = GX[(v99 * 4u) >> 2u];
          let v101 = v78 & 3u;
          let v102 = v101 * 8u;
          let v103 = v102 & 31u;
          let v104 = v100 >> v103;
          let v105 = v104 & 255u;
          p35 = v105;
          break;
        }
        loop {
          if v58 {
            loop {
              let v106 = p35 & 32768u;
              let v107 = v106 << 16u;
              let v108 = p35 >> 10u;
              let v109 = v108 & 31u;
              let v110 = p35 & 1023u;
              let v111 = (v109 == 31u);
              if v111 {
                let v112 = v107 | 2139095040u;
                let v113 = v110 << 13u;
                let v114 = v112 | v113;
                let v115 = bitcast<f32>(v114);
                p36 = v115;
                break;
              }
              let v116 = (v109 == 0u);
              if v116 {
                let v117 = (v110 == 0u);
                if v117 {
                  let v118 = bitcast<f32>(v107);
                  p36 = v118;
                  break;
                }
                let v119 = f32(v110);
                let v120 = v119 * 5.9604645E-8f;
                let v121 = bitcast<u32>(v120);
                let v122 = v121 | v107;
                let v123 = bitcast<f32>(v122);
                p36 = v123;
                break;
              }
              let v124 = v109 + 112u;
              let v125 = v124 << 23u;
              let v126 = v107 | v125;
              let v127 = v110 << 13u;
              let v128 = v126 | v127;
              let v129 = bitcast<f32>(v128);
              p36 = v129;
              break;
            }
            p37 = p36;
            break;
          }
          let v130 = (v43 == 2u);
          if v130 {
            let v131 = p35 << 16u;
            let v132 = bitcast<f32>(v131);
            p37 = v132;
            break;
          }
          let v133 = bitcast<f32>(p35);
          p37 = v133;
          break;
        }
        if v70 {
          let v134 = bitcast<u32>(p37);
          let v135 = v134 & 2139095040u;
          let v136 = (v135 == 2139095040u);
          if v136 {
            let v137 = v134 & 8388607u;
            let v138 = (v137 != 0u);
            p38 = v138;
          } else {
            p38 = v136;
          }
          let v139 = !p38;
          if v139 {
            let v140 = (p37 > p12);
            p39 = v140;
          } else {
            p39 = v139;
          }
          if p39 {
            p40 = p37;
          } else {
            p40 = p12;
          }
          p41 = p40;
        } else {
          let v141 = p12 + p37;
          p41 = v141;
        }
        continuing {
          let v142 = p13 + 256u;
          p12 = p41;
          p13 = v142;
        }
      }
      p14 = p12;
    } else {
      p14 = p10;
    }
    let v143 = v42[0];
    gsh[v143] = p14;
    workgroupBarrier();
    p15 = 128u;
    loop {
      let v144 = (p15 > 0u);
      if !(v144) {
        break;
      }
      let v145 = (v143 < p15);
      if v145 {
        let v146 = gsh[v143];
        let v147 = v143 + p15;
        let v148 = gsh[v147];
        if v70 {
          let v149 = (v148 > v146);
          if v149 {
            p30 = v148;
          } else {
            p30 = v146;
          }
          p31 = p30;
        } else {
          let v150 = v146 + v148;
          p31 = v150;
        }
        gsh[v143] = p31;
      }
      workgroupBarrier();
      continuing {
        let v151 = p15 >> 1u;
        p15 = v151;
      }
    }
    let v152 = (v143 == 0u);
    if v152 {
      p16 = p8;
    } else {
      p16 = v152;
    }
    if p16 {
      let v153 = gsh[0];
      if v70 {
        let v154 = max(v153, p3);
        p17 = v154;
      } else {
        let v155 = gl[0][1];
        let v156 = f32(v155);
        let v157 = v153 / v156;
        p17 = v157;
      }
      loop {
        if v58 {
          loop {
            let v158 = bitcast<u32>(p17);
            let v159 = v158 >> 16u;
            let v160 = v159 & 32768u;
            let v161 = v158 & 2147483647u;
            let v162 = (v161 > 2139095040u);
            if v162 {
              let v163 = v160 | 32256u;
              p26 = v163;
              break;
            }
            let v164 = (v161 >= 1199566848u);
            if v164 {
              let v165 = v160 | 31744u;
              p26 = v165;
              break;
            }
            let v166 = (v161 < 855638017u);
            if v166 {
              p26 = v160;
              break;
            }
            let v167 = v161 >> 23u;
            let v168 = (v167 < 113u);
            if v168 {
              let v169 = v161 & 8388607u;
              let v170 = v169 | 8388608u;
              let v171 = 126u - v167;
              let v172 = v171 & 31u;
              let v173 = v170 >> v172;
              let v174 = 1u << v172;
              let v175 = v174 - 1u;
              let v176 = v170 & v175;
              let v177 = v171 - 1u;
              let v178 = v177 & 31u;
              let v179 = 1u << v178;
              let v180 = (v176 > v179);
              if v180 {
                p24 = v180;
              } else {
                let v181 = (v176 == v179);
                if v181 {
                  let v182 = v173 & 1u;
                  let v183 = (v182 != 0u);
                  p23 = v183;
                } else {
                  p23 = v181;
                }
                p24 = p23;
              }
              if p24 {
                let v184 = v173 + 1u;
                p25 = v184;
              } else {
                p25 = v173;
              }
              let v185 = v160 | p25;
              p26 = v185;
              break;
            }
            let v186 = v161 & 8388607u;
            let v187 = v167 - 112u;
            let v188 = v187 << 10u;
            let v189 = v186 >> 13u;
            let v190 = v188 | v189;
            let v191 = v186 & 8191u;
            let v192 = (v191 > 4096u);
            if v192 {
              p21 = v192;
            } else {
              let v193 = (v191 == 4096u);
              if v193 {
                let v194 = v190 & 1u;
                let v195 = (v194 != 0u);
                p20 = v195;
              } else {
                p20 = v193;
              }
              p21 = p20;
            }
            if p21 {
              let v196 = v190 + 1u;
              p22 = v196;
            } else {
              p22 = v190;
            }
            let v197 = v160 | p22;
            p26 = v197;
            break;
          }
          p27 = p26;
          break;
        }
        let v198 = (v43 == 2u);
        if v198 {
          loop {
            let v199 = bitcast<u32>(p17);
            let v200 = v199 & 2139095040u;
            let v201 = (v200 == 2139095040u);
            if v201 {
              let v202 = v199 & 8388607u;
              let v203 = (v202 != 0u);
              p18 = v203;
            } else {
              p18 = v201;
            }
            if p18 {
              let v204 = v199 >> 16u;
              let v205 = v204 | 64u;
              let v206 = v205 & 65535u;
              p19 = v206;
              break;
            }
            let v207 = v199 + 32767u;
            let v208 = v199 >> 16u;
            let v209 = v208 & 1u;
            let v210 = v207 + v209;
            let v211 = v210 >> 16u;
            p19 = v211;
            break;
          }
          p27 = p19;
          break;
        }
        let v212 = bitcast<u32>(p17);
        p27 = v212;
        break;
      }
      let v213 = (v45 == 1u);
      if v213 {
        p28 = p27;
      } else {
        let v214 = p6 * 16u;
        let v215 = v214 & 31u;
        let v216 = 65535u << v215;
        let v217 = ~v216;
        let v218 = p4 & v217;
        let v219 = p27 << v215;
        let v220 = v219 & v216;
        let v221 = v218 | v220;
        p28 = v221;
      }
      p29 = p28;
    } else {
      p29 = p4;
    }
    workgroupBarrier();
    continuing {
      let v222 = p6 + 1u;
      p4 = p29;
      p5 = p9;
      p6 = v222;
    }
  }
  let v223 = v42[0];
  let v224 = (v223 == 0u);
  if v224 {
    p7 = p5;
  } else {
    p7 = v224;
  }
  if p7 {
    let v225 = v53 * 4u;
    let v226 = v225 >> 2u;
    GO[(v226 * 4u) >> 2u] = p4;
  }
  return;
}
